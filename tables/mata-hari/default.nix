{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "mata-hari";
  version = "2.0.0";
  title = "Mata Hari";
  author = "UnclePaulie";
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Mata Hari (Bally 1978).zip";
    hash = "sha256-4CkuZw34m78nLoAAHdMuyhQPteFfPSHkoS2GBUCYpcA=";
  };
}
