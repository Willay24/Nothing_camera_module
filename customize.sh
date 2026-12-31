DEV="$(getprop ro.product.vendor.device) $(getprop ro.product.device)"
case "$DEV" in
  *Spacewar*) ;;
  *) abort "! This module is only for Nothing Phone (1) / Spacewar (found: $DEV)" ;;
esac

ui_print "- Setting permissions and SELinux labels"
set_perm_recursive "$MODPATH/system" 0 0 0755 0644 u:object_r:system_file:s0
set_perm_recursive "$MODPATH/system/system_ext/lib64" 0 0 0755 0644 u:object_r:system_lib_file:s0
set_perm_recursive "$MODPATH/system/vendor" 0 2000 0755 0644 u:object_r:vendor_file:s0
set_perm_recursive "$MODPATH/system/vendor/etc/camera" 0 2000 0755 0644 u:object_r:vendor_configs_file:s0
for f in "$MODPATH"/system/vendor/lib64/*.so; do
  set_perm "$f" 0 0 0644 u:object_r:same_process_hal_file:s0
done

SRC=/vendor/etc/public.libraries.txt
DST="$MODPATH/system/vendor/etc/public.libraries.txt"
[ -f "$SRC" ] || abort "! $SRC not found"
mkdir -p "${DST%/*}"
cp "$SRC" "$DST"
grep -q '^libarcsoft_hdr_detection\.so' "$DST" || printf '\nlibarcsoft_hdr_detection.so 64\n' >> "$DST"
CTX=$(ls -Z "$SRC" | awk '{print $1}')
set_perm "${DST%/*}" 0 2000 0755 u:object_r:vendor_configs_file:s0
set_perm "$DST" 0 0 0644 "${CTX:-u:object_r:vendor_configs_file:s0}"

M=libmorpho_MotionSensor.so
case "$(sha1sum /vendor/lib64/$M | awk '{print $1}')" in
  5c8dda2a19942f3ef3a9dd705a6ca45e711e4413|b5f372468941a43bbf5c8082f391dda48002459a)
    set_perm "$MODPATH/system/vendor/lib64/$M" 0 0 0644 u:object_r:vendor_file:s0
    ui_print "- Motion library patched" ;;
  *) abort "! Your $M differs from the one this patch was made for" ;;
esac

ui_print "- Done. Reboot to apply."
