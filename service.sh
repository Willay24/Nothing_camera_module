#!/system/bin/sh
MODDIR=${0%/*}
logcat -G 16M
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 2; done
sh "$MODDIR/lights.sh" >/dev/null 2>&1 &

[ -f "$MODDIR/.granted" ] && exit 0
sleep 10
for p in CAMERA RECORD_AUDIO READ_MEDIA_IMAGES READ_MEDIA_VIDEO ACCESS_FINE_LOCATION ACCESS_COARSE_LOCATION; do
  pm grant com.nothing.camera android.permission.$p
done && touch "$MODDIR/.granted"
