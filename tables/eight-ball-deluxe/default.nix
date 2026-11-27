{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "eight-ball-deluxe";
  version = "2.0";
  title = "Eight Ball Deluxe";
  author = "bord";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Eight Ball Deluxe (Bally 1981).zip";
    hash = "sha256-GpGktSbCceOFmHbSSEHiO/IYfgbuTtqKesY6QmnNpKk=";
  };
}
