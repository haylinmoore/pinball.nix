{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "cactus-canyon";
  version = "1.1";
  title = "Cactus Canyon";
  author = "VPW";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Cactus Canyon (Bally 1998).zip";
    hash = "sha256-5YAfo7GUKmQJklNvIBoDSf4mUZT1PMBlybeQENjZMGI=";
  };
}
