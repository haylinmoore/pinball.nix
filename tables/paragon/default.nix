{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "paragon";
  version = "2.37";
  title = "Paragon";
  author = "bord";
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Paragon (Bally 1979).zip";
    hash = "sha256-PIMKdtzvAnsX4C0NB+1bR6fT2xUOEm28Ln+q81xYHIQ=";
  };
}
