#!/system/bin/sh
MODDIR=${0%/*}
LED=${LED:-/sys/devices/platform/soc/984000.i2c/i2c-0/0-0020/leds/aw210xx_led}
RUN=${RUN:-/dev/spw_glyph}
BR=$(cat "$MODDIR/glyph_brightness" 2>/dev/null)
case "$BR" in ''|*[!0-9]*) BR=2048 ;; esac
[ "$BR" -gt 4095 ] && BR=4095
mkdir -p "$RUN"
rm -f "$RUN/video" "$RUN/fill"

video() {
  if [ "$1" = 1 ]; then echo 1 > "$LED/video_leds_effect"; : > "$RUN/video"
  elif [ -e "$RUN/video" ]; then echo 0 > "$LED/video_leds_effect"; rm -f "$RUN/video"; fi
}
fill() {
  if [ "$1" = 1 ]; then echo "$BR" > "$LED/all_white_leds_br"; : > "$RUN/fill"
  elif [ -e "$RUN/fill" ]; then echo 0 > "$LED/all_white_leds_br"; rm -f "$RUN/fill"; fi
}

while sleep 2; do
  if [ -e "$RUN/video" ] || [ -e "$RUN/fill" ]; then
    pidof com.nothing.camera >/dev/null || { video 0; fill 0; }
  fi
done &

while true; do
  logcat -b main -v raw -T 1 -s SpwGlyph:I | while read -r cmd scene; do
    case "$cmd $scene" in
      "on 1") video 1 ;;
      "off 1") video 0 ;;
      "on 2"|"on 3") fill 1 ;;
      "off 2"|"off 3") fill 0 ;;
      "off all") video 0; fill 0 ;;
    esac
  done
  sleep 5
done
