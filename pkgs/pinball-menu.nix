# A launcher for every table: `pinball` shows a menu, `pinball <table>` plays
# that table directly. Arguments after the table name go to VPX.
#
# The menu depends only on each launcher's derivation, not its output, so
# nothing is downloaded until a table is picked; then only that table is
# built, with `nix-store --realise`.
{ lib, writeShellApplication }:

tables:

let
  entries = lib.concatMapStringsSep "\n"
    (name: lib.concatStringsSep "\t" [
      name
      tables.${name}.table.title
      (builtins.unsafeDiscardOutputDependency tables.${name}.drvPath)
    ])
    (lib.attrNames tables);
in
writeShellApplication {
  name = "pinball";
  text = ''
    entries=${lib.escapeShellArg entries}

    play() {
      while IFS=$'\t' read -r name _ drv; do
        if [[ "$name" == "$1" ]]; then
          shift
          launcher=$(nix-store --realise "$drv" 2> >(grep -v -- "--add-root" >&2) | tail -n 1)
          exec "$launcher/bin/$name" "$@"
        fi
      done <<< "$entries"
      printf 'Unknown table: %s\n' "$1" >&2
      exit 1
    }

    if [[ -z "$entries" ]]; then
      echo "No tables are packaged yet." >&2
      exit 1
    fi
    if [[ $# -gt 0 ]]; then
      play "$@"
    fi

    mapfile -t names < <(cut -f1 <<< "$entries")
    mapfile -t titles < <(cut -f2 <<< "$entries")
    echo "Pick a table to play."
    echo "The first game of a table downloads it, which can take a few minutes."
    PS3="Table number: "
    select _ in "''${titles[@]}"; do
      if [[ "$REPLY" =~ ^[0-9]+$ ]] && (( REPLY >= 1 && REPLY <= ''${#names[@]} )); then
        play "''${names[$REPLY - 1]}"
      fi
      echo "Enter a number from 1 to ''${#names[@]}."
    done
  '';
}
