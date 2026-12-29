{ buildVpxTable, fetchArchiveOrgDir, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "incredible-hulk";
  version = "1.34";
  title = "The Incredible Hulk";
  author = "Styx";
  src = fetchArchiveOrgDir {
    item = "visual-pinball-part-2-of-3-solid-state-table";
    dir = "Visual Pinball (Part 2 of 3)(Solid State Table).zip/roms/vpinball/Solid State/The Incredible Hulk (Gottlieb 1979)(1.34)";
    files = {
      "The Incredible Hulk (Gottlieb 1979)(1.34).vpx" = "sha256-CUUftIwZhPgEtTfReUjluoJP97ix6wfr4izOeVb0l9g=";
    };
  };
  # The ROM next to the table predates the redumped Gottlieb System 1 ROMs
  # that current PinMAME requires.
  roms = [
    (fetchFromArchiveOrg {
      item = "Visual-Pinball-Collection-2025-12-29";
      file = "roms/hulk.zip";
      hash = "sha256-um/4j/AW2qERFqpZMnCMUdZd6k1ogbtlbvTUMqzhznA=";
    })
  ];
}
