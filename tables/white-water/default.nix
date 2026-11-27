{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "white-water";
  version = "1.2";
  title = "White Water";
  author = "Flupper";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "White Water (Williams 1993).zip";
    hash = "sha256-evQiOUCE+wGxDBZyTj/GPqBommKShg4nV9jrT9NZEk4=";
  };
}
