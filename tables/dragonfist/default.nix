{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "dragonfist";
  version = "2.0.5";
  title = "Dragonfist";
  author = "UnclePaulie";
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Dragonfist (Stern 1981).zip";
    hash = "sha256-uJ2mUo6w2juzkb4zgcz8Q3JTrKWuJJI2z3cgMH7lBLs=";
  };
}
