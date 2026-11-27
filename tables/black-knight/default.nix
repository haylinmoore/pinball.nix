{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "black-knight";
  version = "3.0";
  title = "Black Knight";
  author = "bord";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Black Knight (Williams 1980).zip";
    hash = "sha256-3iU9oW8sgid31ANQ1CGbok5qBzKbs/d0lac886Btl00=";
  };
}
