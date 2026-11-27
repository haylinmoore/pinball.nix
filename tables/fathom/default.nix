{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "fathom";
  version = "2.0.1";
  title = "Fathom";
  author = "UnclePaulie";
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Fathom (Bally 1981).zip";
    hash = "sha256-/avju99Y3x4MuiFCISQodqtnC/okzAeFG53IeFj845s=";
  };
}
