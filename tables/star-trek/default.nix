{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "star-trek";
  version = "1.09";
  title = "Star Trek";
  author = "TastyWasps";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Star Trek LE (Stern 2013).zip";
    hash = "sha256-QYK9cI82cPKuH3hSnOCnFPfteYSlqcPpBNHHeLufT6Q=";
  };
}
