#!/system/bin/sh
MODDIR=${0%/*}
NEED_RESTART=0

ns_mount() {
  if nsenter -t 1 -m -- mount -o bind "$1" "$2" 2>/dev/null; then
    return 0
  fi
  mount -o bind "$1" "$2"
}

mount_effect_lib() {
  local target_dir="$1"
  local source_dir="$2"
  local work_dir="$MODDIR/work_mount$target_dir"

  [ -d "$target_dir" ] || return 0
  [ -f "$source_dir/libdax_fx.so" ] || return 0
  [ -f "$target_dir/libdax_fx.so" ] && return 0

  [ -d "$work_dir" ] && rm -rf "$work_dir"
  mkdir -p "$work_dir"
  cp -af "$target_dir"/* "$work_dir/" 2>/dev/null
  cp -f "$source_dir/libdax_fx.so" "$work_dir/libdax_fx.so"
  chcon -R --reference="$target_dir" "$work_dir" 2>/dev/null
  if ns_mount "$work_dir" "$target_dir"; then
    NEED_RESTART=1
  fi
}

mount_config() {
  local original="$1"
  local module_path="$2"

  [ -f "$original" ] || return 0
  [ -f "$module_path" ] || return 0
  cmp -s "$original" "$module_path" && return 0
  if ns_mount "$module_path" "$original"; then
    NEED_RESTART=1
  fi
}

kill_audio_procs() {
  for proc in audioserver audiohalservice; do
    local pids
    pids=$(ps -A 2>/dev/null | grep "$proc" | grep -v grep | awk '{ if ($1 ~ /^[0-9]+$/) print $1; else if ($2 ~ /^[0-9]+$/) print $2 }')
    for pid in $pids; do
      kill "$pid" 2>/dev/null
    done
  done
}

mount_effect_lib "/vendor/lib64/soundfx" "$MODDIR/system/vendor/lib64/soundfx"
mount_effect_lib "/system/lib64/soundfx" "$MODDIR/system/lib64/soundfx"

for original in $(find /odm /system /vendor -type f \( -name 'audio_effects*.conf' -o -name 'audio_effects*.xml' \) 2>/dev/null); do
  case "$original" in
    /vendor/*) module_path="$MODDIR/system$original" ;;
    /odm/*) module_path="$MODDIR/system$original" ;;
    *) module_path="$MODDIR$original" ;;
  esac
  mount_config "$original" "$module_path"
done

if [ "$NEED_RESTART" -eq 1 ]; then
  kill_audio_procs
fi
