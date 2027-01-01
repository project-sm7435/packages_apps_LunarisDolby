DYNLIB=true

REPLACE="
"

set_permissions() {
  if [ "$IS64BIT" ]; then
    set_perm_recursive $MODPATH$LIBDIR/lib64/soundfx 0 0 0755 0644
    chcon -R u:object_r:vendor_file:s0 $MODPATH$LIBDIR/lib64/soundfx 2>/dev/null
  fi
  if [ -d "$MODPATH/system/system_ext" ]; then
    set_perm_recursive $MODPATH/system/system_ext 0 0 0755 0644
    chcon -R u:object_r:system_file:s0 $MODPATH/system/system_ext 2>/dev/null
  fi
}

SKIPUNZIP=1
unzip -qjo "$ZIPFILE" 'common/functions.sh' -d $TMPDIR >&2
. $TMPDIR/functions.sh
rm -f $MODPATH/skip_mount $MODPATH/skip_mountify
