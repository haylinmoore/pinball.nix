{ buildVpxTable, fetchArchiveOrgDir }:

buildVpxTable {
  pname = "stars";
  version = "1.2";
  title = "Stars";
  src = fetchArchiveOrgDir {
    item = "visual-pinball-part-2-of-3-solid-state-table";
    dir = "Visual Pinball (Part 2 of 3)(Solid State Table).zip/roms/vpinball/Solid State/Stars (Stern 1978)(1.2)";
    files = {
      "Stars (Stern 1978)(1.2).vpx" = "sha256-WdTWXPOh69LDOY47mV6xSnrWB9/3ogunK7YCUJplii8=";
      "pinmame/roms/stars.zip" = "sha256-2mciKOzg/3xNIwGM30nAjtJOLsDH0ONLioA5knHCHos=";
    };
  };
}
