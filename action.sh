#!/system/bin/sh
OUT=/sdcard/noscam_full.txt
{
  echo "== vendor public libraries"; cat /vendor/etc/public.libraries.txt
  echo "== props"; getprop | grep -i camera
  echo "== camera service"; dumpsys media.camera
  echo "== kernel denials"; dmesg | grep 'avc:'
  echo "== logcat"; logcat -d -b all
} > "$OUT" 2>&1
gzip -f "$OUT"
echo "Saved $OUT.gz"
