{ buildVpxTable, fetchArchiveOrgDir }:

buildVpxTable {
  pname = "who-dunnit";
  version = "1.0";
  title = "WHO dunnit";
  author = "ninuzzu";
  src = fetchArchiveOrgDir {
    item = "visual-pinball-part-2-of-3-solid-state-table";
    dir = "Visual Pinball (Part 2 of 3)(Solid State Table).zip/roms/vpinball/Solid State/WHO Dunnit (Bally 1995)(1.0)";
    files = {
      "WHO Dunnit (Bally 1995)(1.0).vpx" = "sha256-Ne1liA++Ld5sJvxKDqZje5m8N8dNkhQvnX/YppntcBE=";
      "WHO Dunnit (Bally 1995)(1.0).directb2s" = "sha256-oTW3ZndMtZdJYLeyk4u8+hULiWzSdccRIp3QHIFWN5g=";
      "pinmame/roms/wd_12.zip" = "sha256-RpoA7Qjklp383A9eMRmlvOSh+ygQxzp1CPguRXaHvLA=";
    };
  };
}
