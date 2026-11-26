# Wrap a table from buildVpxTable in a launcher that plays it.
#
# VPX reads the script, backglass, PinUP videos, settings and PinMAME files
# next to the real path of the .vpx, and writes PinMAME NVRAM and settings
# there. So the launcher keeps a writable state directory per table with a
# copy of the .vpx, writable copies of the settings and pinmame/, and
# symlinks into the store for everything else.
{ lib, writeShellApplication, visual-pinball-x }:

table:

writeShellApplication {
  name = table.pname;
  text = ''
    state="''${PINBALL_STATE_DIR:-''${XDG_DATA_HOME:-$HOME/.local/share}/pinball}/${table.pname}"
    mkdir -p "$state"
    for src in ${table}/*; do
      base=''${src##*/}
      case "$base" in
        pinmame) cp -rn --no-preserve=mode "$src" "$state/" ;;
        *.ini) cp -n --no-preserve=mode "$src" "$state/" ;;
        *.vpx)
          if [[ "$(cat "$state/.source" 2>/dev/null)" != ${table} || ! -f "$state/$base" ]]; then
            rm -f "$state/$base"
            cp --reflink=auto --no-preserve=mode "$src" "$state/$base"
            echo ${table} > "$state/.source"
          fi ;;
        *) ln -sfn "$src" "$state/$base" ;;
      esac
    done
    exec ${lib.getExe visual-pinball-x} -EnableTrueFullscreen "$@" \
      -Play "$state/"${lib.escapeShellArg "${table.title}.vpx"}
  '';
  derivationArgs = {
    passthru = { inherit table; };
    # The launcher is a tiny script, but its inputs include the whole table;
    # never send those to a remote builder or look for it in a cache.
    preferLocalBuild = true;
    allowSubstitutes = false;
  };
  meta = { inherit (table.meta) description; };
}
