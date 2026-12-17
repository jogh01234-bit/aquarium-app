Add-Type -AssemblyName System.Drawing
function Draw($size, $pad, $path) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp); $g.SmoothingMode = 'AntiAlias'
  $rect = New-Object System.Drawing.Rectangle 0,0,$size,$size
  $br = New-Object System.Drawing.Drawing2D.LinearGradientBrush $rect, ([System.Drawing.Color]::FromArgb(94,200,235)), ([System.Drawing.Color]::FromArgb(24,110,170)), 90
  $g.FillRectangle($br, $rect)
  $u = ($size - 2*$pad) / 100.0
  function P($v) { return $pad + $v * $u }
  $orange = [System.Drawing.Brushes]::OrangeRed; $white = [System.Drawing.Brushes]::White; $black = [System.Drawing.Brushes]::Black
  $g.FillPolygon($orange, @(
    (New-Object System.Drawing.PointF (P 70), (P 50)), (New-Object System.Drawing.PointF (P 92), (P 30)), (New-Object System.Drawing.PointF (P 92), (P 70))))
  $g.FillEllipse($orange, (P 10), (P 28), (80*$u), (44*$u))
  $g.FillRectangle($white, (P 42), (P 31), (7*$u), (38*$u))
  $g.FillRectangle($white, (P 58), (P 33), (6*$u), (34*$u))
  $g.FillEllipse($white, (P 20), (P 40), (12*$u), (12*$u))
  $g.FillEllipse($black, (P 24), (P 43), (6*$u), (6*$u))
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $g.Dispose(); $bmp.Dispose()
}
$d = $PSScriptRoot
Draw 192 10 "$d\icon-192.png"
Draw 512 26 "$d\icon-512.png"
Draw 512 90 "$d\icon-maskable-512.png"
