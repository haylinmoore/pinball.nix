{ buildVpxTable, fetchArchiveOrgDir }:

buildVpxTable {
  pname = "hot-doggin";
  version = "2.0";
  title = "Hot Doggin'";
  author = "Bigus";
  src = fetchArchiveOrgDir {
    item = "visual-pinball-part-2-of-3-solid-state-table";
    dir = "Visual Pinball (Part 2 of 3)(Solid State Table).zip/roms/vpinball/Solid State/Hot Doggin' (Bally 1979)(Bigus 2.0)";
    files = {
      "Hot Doggin' (Bally 1979)(Bigus 2.0).vpx" = "sha256-fSldLfc/93UlGKuJzwTSm3gZq1fMLLcFTgxK+l8N3/E=";
      "pinmame/roms/hotdoggb.zip" = "sha256-CqPvPoUS7oDrLn3cIihcalkgwYm4YWXp/1U5CY6hCfc=";
    };
  };
}
