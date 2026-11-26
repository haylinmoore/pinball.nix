'****************************************************************
' Score display added by pinball.nix for VPX Standalone.
' This table shows its score only in windows outside the playfield, which
' a fullscreen playfield covers. Draw the score with FlexDMD and show it on
' the implicit DMD overlay that VPX Standalone adds to every table.
'****************************************************************
Dim PinballNixDMD, PinballNixDMDTop, PinballNixDMDScore

' Sets the top line of text and the score to show.
Sub PinballNixScore(top, points)
@body@
End Sub

Sub ImplicitDMD_Init
	Dim fontSmall, fontBig, scene
	On Error Resume Next
	Set PinballNixDMD = CreateObject("FlexDMD.FlexDMD")
	On Error Goto 0
	If Not IsObject(PinballNixDMD) Then Exit Sub
	PinballNixDMD.GameName = "pinball-nix-score"
	PinballNixDMD.Width = 128
	PinballNixDMD.Height = 32
	PinballNixDMD.RenderMode = 2 ' RGB
	PinballNixDMD.Clear = True ' redraw from black each frame, not over the last
	PinballNixDMD.Show = False
	PinballNixDMD.Run = True
	Set fontSmall = PinballNixDMD.NewFont("FlexDMD.Resources.udmd-f5by7.fnt", RGB(255, 140, 0), vbBlack, 0)
	Set fontBig = PinballNixDMD.NewFont("FlexDMD.Resources.udmd-f7by13.fnt", RGB(255, 140, 0), vbBlack, 0)
	Set scene = PinballNixDMD.NewGroup("Score")
	Set PinballNixDMDTop = PinballNixDMD.NewLabel("Top", fontSmall, " ")
	Set PinballNixDMDScore = PinballNixDMD.NewLabel("Score", fontBig, " ")
	scene.AddActor PinballNixDMDTop
	scene.AddActor PinballNixDMDScore
	PinballNixDMD.LockRenderThread
	PinballNixDMD.Stage.AddActor scene
	PinballNixDMD.UnlockRenderThread
	Me.X = 10
	Me.Y = 10
	Me.Width = 128 * 3
	Me.Height = 32 * 3
	Me.Visible = True
	Me.TimerInterval = 100
	Me.TimerEnabled = True
End Sub

Sub ImplicitDMD_Timer
	Dim top, points, pixels
	PinballNixScore top, points
	PinballNixDMD.LockRenderThread
	PinballNixDMDTop.Text = top
	PinballNixDMDTop.SetAlignedPosition 64, 1, 1 ' top centre
	PinballNixDMDScore.Text = FormatNumber(points, 0)
	PinballNixDMDScore.SetAlignedPosition 64, 31, 7 ' bottom centre
	PinballNixDMD.UnlockRenderThread
	pixels = PinballNixDMD.DmdColoredPixels
	If Not IsEmpty(pixels) Then
		DMDWidth = 128
		DMDHeight = 32
		DMDColoredPixels = pixels
	End If
End Sub
