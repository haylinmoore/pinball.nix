{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "space-cadet";
  version = "4.3";
  title = "Space Cadet";
  author = "JPSalas";
  src = fetchFromArchiveOrg {
    item = "vpinball-x-73-space-cadet";
    file = "VPinballX73_Minimal.zip/VPinballX73_Minimal/tables/JP's Space Cadet v4.3.vpx";
    hash = "sha256-56N7naNAHt59VWB4J5bj1gGxC5+HVQ3KF6bW/cvGtdw=";
  };
}
