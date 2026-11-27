{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "attack-from-mars";
  version = "1.3.11";
  title = "Attack from Mars";
  author = "g5k";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Attack from Mars (1995 Bally).zip";
    hash = "sha256-HgXd+Ui0WqQcNaMkdurgcBGCrPavB68yRvrY0954LMk=";
  };
}
