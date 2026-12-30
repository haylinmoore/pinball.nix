{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "embryon";
  version = "2.0.2";
  title = "Embryon";
  author = "UnclePaulie";
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Embryon (Bally 1981).zip";
    hash = "sha256-b+iCakBG4DAgy4GZsXx9JkItgMlMvZtfW3aPzD4Us0A=";
  };
}
