if service list 2>/dev/null | grep -qi 'android.hardware.audio.effect.IFactory'; then
  ui_print "! AIDL audio effect HAL detected"
  abort "! AIDL audio effect HAL is not supported by this module"
fi

echo -n $LIBPATCH >$MODPATH/libpatch.txt

ui_print "    Installing 64-bit Dolby DSP driver (libdax_fx.so)..."

if [ ! "$IS64BIT" ]; then
  abort "! 64-bit device required"
fi

DRV_SRC="$MODPATH/common/files/libdax_fx_$ABI.so"
[ -f "$DRV_SRC" ] || DRV_SRC="$MODPATH/common/files/libdax_fx_arm64-v8a.so"
cp_ch -n "$DRV_SRC" "$MODPATH$LIBDIR/lib64/soundfx/libdax_fx.so"

ui_print "    Patching audio_effects configs (dax_fx + music_helper fix)..."
CFGS="$(find /odm /system /vendor -type f \( -name "*audio_effects*.conf" -o -name "*audio_effects*.xml" \) 2>/dev/null)"
for OFILE in ${CFGS}; do
  FILE="$MODPATH$(echo "$OFILE" | sed -e "s|^/vendor|/system/vendor|g" -e "s|^/odm|/system/odm|g" -e "s|^/system_ext|/system/system_ext|g")"
  cp_ch -n "$OFILE" "$FILE"
  case "$FILE" in
  *.conf)
    sed -i "/dax_fx {/,/}/d" "$FILE"
    sed -i "/music_helper {/,/}/d" "$FILE"
    sed -i "/music_helper/d" "$FILE"
    sed -i "s/^effects {/effects {\n  dax_fx {\n    library dax_fx\n    uuid 90380da3-8536-4744-a6a3-5731970e640f\n  }/g" "$FILE"
    sed -i "s/^libraries {/libraries {\n  dax_fx {\n    path $LIBPATCH\/lib64\/soundfx\/libdax_fx.so\n  }/g" "$FILE"
    ;;
  *.xml)
    sed -i "/dax_fx/d" "$FILE"
    sed -i "/music_helper/d" "$FILE"
    sed -i "/<libraries>/ a\        <library name=\"dax_fx\" path=\"libdax_fx.so\"\/>" "$FILE"
    sed -i "/<effects>/ a\        <effect name=\"dax_fx\" library=\"dax_fx\" uuid=\"90380da3-8536-4744-a6a3-5731970e640f\"\/>" "$FILE"
    ;;
  esac
done
