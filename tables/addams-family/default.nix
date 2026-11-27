{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "addams-family";
  version = "2.4.41";
  title = "The Addams Family";
  author = "g5k";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Addams Family, The (Bally 1992).zip";
    hash = "sha256-RZym0aD/a+8Xek/a5bsmDXtTK7Mxcdc7jfyB0/asAxE=";
  };
}
