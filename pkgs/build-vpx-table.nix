# Build a playable VPX table from any source: a zip, a directory or a bare
# .vpx file. The source must contain exactly one .vpx; the script, backglass
# and settings with the same basename, and the pinmame/ and pupvideos/
# directories next to it, are installed alongside as <title>.<ext>.
# roms/ and nvram/ directories next to it go into pinmame/.
#
# Some tables show their score only in separate windows, such as a PinUP or
# backglass screen, which a fullscreen playfield covers. `scoreDisplay` adds
# a score overlay to the playfield window; see ./score-display.vbs.
{ lib, stdenvNoCC, unzip, gnupatch, visual-pinball-x }:

{ pname
, version
, title
, src
, author ? null
  # Extra PinMAME ROM zips for sources that do not ship them.
, roms ? [ ]
  # Patches to the table script, for tables that need fixes to run under
  # VPX Standalone. The script is extracted from the .vpx if none is shipped.
, scriptPatches ? [ ]
  # The body of a VBScript Sub that sets `top`, a line of text, and `points`,
  # the score to show, from the table script's own variables.
, scoreDisplay ? null
, meta ? { }
}:

let
  editsScript = scriptPatches != [ ] || scoreDisplay != null;
in
stdenvNoCC.mkDerivation {
  inherit pname version src title roms scriptPatches;
  scoreDisplay = lib.optionalString (scoreDisplay != null)
    (lib.replaceStrings [ "@body@" ] [ scoreDisplay ] (lib.readFile ./score-display.vbs));

  nativeBuildInputs = [ unzip ]
    ++ lib.optionals editsScript [ gnupatch visual-pinball-x ];

  unpackPhase = ''
    runHook preUnpack
    mkdir source
    if [[ -d "$src" ]]; then
      cp -rL --no-preserve=mode "$src/." source/
    elif [[ "$src" == *.zip ]]; then
      unzip -q "$src" -d source
    else
      cp "$src" "source/$(stripHash "$src")"
    fi
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mapfile -t found < <(find source -name '*.vpx')
    if [[ ''${#found[@]} -ne 1 ]]; then
      echo "expected exactly one .vpx in the source, found ''${#found[@]}: ''${found[*]}" >&2
      exit 1
    fi
    vpx=''${found[0]}
    stem=''${vpx%.vpx}
    dir=$(dirname "$vpx")

    mkdir -p "$out"
    mv "$vpx" "$out/$title.vpx"
    for ext in vbs directb2s ini; do
      if [[ -f "$stem.$ext" ]]; then mv "$stem.$ext" "$out/$title.$ext"; fi
    done
    for sub in pinmame pupvideos; do
      if [[ -d "$dir/$sub" ]]; then mv "$dir/$sub" "$out/"; fi
    done
    # Some collections keep PinMAME files beside the table instead.
    for sub in roms nvram; do
      if [[ -d "$dir/$sub" ]]; then
        mkdir -p "$out/pinmame/$sub"
        cp -rn "$dir/$sub/." "$out/pinmame/$sub/"
      fi
    done

    for rom in $roms; do
      mkdir -p "$out/pinmame/roms"
      cp "$rom" "$out/pinmame/roms/$(stripHash "$rom")"
    done

    if [[ -n "$scriptPatches$scoreDisplay" && ! -f "$out/$title.vbs" ]]; then
      HOME=$TMPDIR visual-pinball-x -PrefPath "$TMPDIR/vpinball/" \
        -ExtractVBS "$out/$title.vpx" >/dev/null 2>&1 || true
    fi
    for p in $scriptPatches; do
      patch --binary -s "$out/$title.vbs" < "$p"
    done
    if [[ -n "$scoreDisplay" ]]; then
      printf '\r\n%s' "$scoreDisplay" >> "$out/$title.vbs"
    fi

    runHook postInstall
  '';

  # Table sources are large and mostly not redistributable; never substitute.
  preferLocalBuild = true;
  allowSubstitutes = false;

  meta = {
    description = "${title} table for Visual Pinball X"
      + lib.optionalString (author != null) " by ${author}";
    platforms = lib.platforms.all;
  } // meta;
}
