{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "x-men";
  version = "1.0";
  title = "X-Men";
  author = "VPW";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "X-Men (Stern 2012).zip";
    hash = "sha256-okua2qQs9dJG7Uh536re4RUViWOfQtRDCLzBlKofRGM=";
  };
}
