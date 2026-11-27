{ buildVpxTable, fetchFromArchiveOrg }:

buildVpxTable {
  pname = "black-knight-sword-of-rage";
  version = "3.8.5";
  title = "Black Knight Sword of Rage";
  author = "Vinch52";
  src = fetchFromArchiveOrg {
    item = "batocera-43.1-vpinball-roms";
    file = "Black Knight- Sword Of Rage (Stern 2019)-1080P Layout.zip";
    hash = "sha256-wLQUDKeL3FYmo+RuyoES5hkLRfu16DVSAV4rokkkQ+Q=";
  };
  # Fixes the table script for VPX Standalone; see the patch for details.
  scriptPatches = [ ./standalone.patch ];
  # The score is otherwise only on the PinUP screens.
  scoreDisplay = ''
    If bGameInPlay Then
      top = "PLAYER " & CurrentPlayer & "  BALL " & (bpgcurrent - BallsRemaining(CurrentPlayer) + 1)
      points = Score(CurrentPlayer)
    Else
      top = "GAME OVER"
      points = Score(1)
    End If
  '';
}
