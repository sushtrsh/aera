#!/system/bin/sh
# Sync recovery clock for TLS verification
LOG=/tmp/time_sync.log
BB=/sbin/busybox

set_min_build_time() {
    BUILD_UTC=$(getprop ro.bootimage.build.date.utc_aera)
    case "$BUILD_UTC" in
        ''|*[!0-9]*) return 0 ;;
    esac
    [ "$BUILD_UTC" -le 0 ] 2>/dev/null && return 0
    NOW=$($BB date +%s 2>/dev/null || echo 0)
    if [ "$NOW" -lt "$BUILD_UTC" ] 2>/dev/null; then
        BUILD_ISO=$($BB date -u -d "@$BUILD_UTC" '+%Y-%m-%d %H:%M:%S' 2>/dev/null)
        if [ -n "$BUILD_ISO" ]; then
            $BB date -u -s "$BUILD_ISO" >> "$LOG" 2>&1
            echo "baseline set: $BUILD_ISO" >> "$LOG"
        fi
    fi
}

sync_http_date() {
    for URL in http://connectivitycheck.gstatic.com/generate_204 http://1.1.1.1; do
        HDR=$($BB wget -S -O /dev/null -T 5 "$URL" 2>&1 | $BB grep -i '^ *Date:' | $BB head -n 1)
        [ -z "$HDR" ] && continue
        ISO=$(echo "$HDR" | $BB awk '
BEGIN { m["Jan"]="01"; m["Feb"]="02"; m["Mar"]="03"; m["Apr"]="04"; m["May"]="05"; m["Jun"]="06"; m["Jul"]="07"; m["Aug"]="08"; m["Sep"]="09"; m["Oct"]="10"; m["Nov"]="11"; m["Dec"]="12" }
{ for(i=1;i<=NF;i++) if($i ~ /^[0-9]{1,2}$/ && $(i+1) in m && $(i+2) ~ /^[0-9]{4}$/) { printf "%s-%s-%02d %s", $(i+2), m[$(i+1)], $i, $(i+3); exit } }')
        if [ -n "$ISO" ] && $BB date -u -s "$ISO" >> "$LOG" 2>&1; then
            echo "http sync ok ($URL): $ISO" >> "$LOG"
            return 0
        fi
    done
    return 1
}

set_min_build_time

if [ "$1" = "online" ]; then
    i=0
    while [ $i -lt 15 ]; do
        if $BB grep -q '00000000' /proc/net/route 2>/dev/null; then
            break
        fi
        i=$((i + 1))
        sleep 2
    done
    if $BB timeout 5 $BB rdate -s time.nist.gov >> "$LOG" 2>&1; then
        echo "rdate sync ok: $($BB date -u)" >> "$LOG"
    else
        sync_http_date
    fi
fi
