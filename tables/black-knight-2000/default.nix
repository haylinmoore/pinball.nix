{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "black-knight-2000";
  version = "2.0.2";
  title = "Black Knight 2000";
  author = "UnclePaulie";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Black Knight 2000 (Williams 1989).zip";
    hash = "sha256-ApjdEwpk46t/x6gpUXgGpjnvfvDbkAMY1wTKBhyr6x0=";
  };
}
