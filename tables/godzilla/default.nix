{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "godzilla";
  version = "2.6";
  title = "Godzilla";
  author = "Marty02";
  # Shows the DMD in the playfield window; see the patch for details.
  scriptPatches = [ ./dmd-overlay.patch ];
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Godzilla (Stern 2021).zip";
    hash = "sha256-AFSMMfQYLvdiE2E+qvZzZvzI92n/sEqkQYsTRW7bGfA=";
  };
}
