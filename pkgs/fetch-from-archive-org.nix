# Fetch one file from an archive.org item. `file` is the path within the item
# and may continue into a zip, since archive.org serves zip members directly:
#   file = "Big Collection.zip/tables/My Table/My Table.vpx";
{ lib, fetchurl }:

{ item, file, hash }:

fetchurl {
  name = lib.strings.sanitizeDerivationName (baseNameOf file);
  url = "https://archive.org/download/${item}/"
    + lib.concatMapStringsSep "/" lib.escapeURL (lib.splitString "/" file);
  inherit hash;
}
