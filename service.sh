#!/system/bin/sh
MODDIR=${0%/*}
resetprop camera.disable_zsl_mode false
resetprop vendor.display.enable_camera_smooth 0
logcat -G 16M
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 2; done
chmod 0666 /sys/devices/platform/soc/984000.i2c/i2c-0/0-0020/leds/aw210xx_led/video_leds_effect /sys/devices/platform/soc/984000.i2c/i2c-0/0-0020/leds/aw210xx_led/all_white_leds_br

[ -f "$MODDIR/.granted" ] && exit 0
sleep 10
for p in CAMERA RECORD_AUDIO READ_MEDIA_IMAGES READ_MEDIA_VIDEO ACCESS_FINE_LOCATION ACCESS_COARSE_LOCATION; do
  pm grant com.nothing.camera android.permission.$p
done && touch "$MODDIR/.granted"
