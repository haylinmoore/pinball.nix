{ buildVpxTable, fetchArchiveOrgDir }:

buildVpxTable {
  pname = "full-house";
  version = "1.1.0";
  title = "Full House";
  author = "Drinkcristal";
  src = fetchArchiveOrgDir {
    item = "visual-pinball-part-1of-3-electro-mechanical-table";
    dir = "Visual Pinball (Part 1of3)(Electro-Mechanical Table).zip/roms/vpinball/Electro-Mechanical/Full House (Williams 1966)(1.1.0)";
    files = {
      "Full House (Williams 1966)(1.1.0).vpx" = "sha256-F2d99S3QNvfmwzKG/o7iHZ1EO0fLCKDna9KktLHBvvc=";
      "Full House (Williams 1966)(1.1.0).directb2s" = "sha256-QHH9p0KSlVp6F8WjtJ8bynZwN5MoTzIqpvNAW80YpaE=";
    };
  };
  # The score is otherwise only on the backglass.
  scoreDisplay = ''
    If InProgress Then
      top = "BALL " & ballinplay & "  CREDITS " & credits
    Else
      top = "CREDITS " & credits
    End If
    points = score1 + 10 * score2 + 100 * score3 + 1000 * score4 + 10000 * score5
  '';
}
