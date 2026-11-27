{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "surf-champ";
  version = "2.0.1";
  title = "Surf Champ";
  author = "EMUnderdogs";
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Surf Champ (Gottlieb 1976).zip";
    hash = "sha256-wyNq851W1BqSXbaFZTewRe03D6p4xxd9jAilZT1ilp8=";
  };
}
