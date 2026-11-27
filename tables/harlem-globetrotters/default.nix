{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "harlem-globetrotters";
  version = "1.0";
  title = "Harlem Globetrotters On Tour";
  author = "VPW";
  # 5 balls and scanning G-L-O-B-E lites; see the patch for details.
  scriptPatches = [ ./dips.patch ];
  src = fetchFromArchiveOrg {
    item = "24-stern-2009";
    file = "Harlem Globetrotters (Bally 1979).zip";
    hash = "sha256-JhJaTKFjeaMNsbyoQXibrtJuvOfL35p87m1wZx6dum8=";
  };
}
