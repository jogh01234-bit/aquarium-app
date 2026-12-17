Add-Type -AssemblyName System.Drawing
function Draw($size, $pad, $path) {
  $bmp = New-Object System.Drawing.Bitmap $size, $size
  $g = [System.Drawing.Graphics]::FromImage($bmp); $g.SmoothingMode = 'AntiAlias'
  $rect = New-Object System.Drawing.Rectangle 0,0,$size,$size
  $br = New-Object System.Drawing.Drawing2D.LinearGradientBrush $rect, ([System.Drawing.Color]::FromArgb(110,196,240)), ([System.Drawing.Color]::FromArgb(240,200,100)), 90
  $g.FillRectangle($br, $rect)
  $u = ($size - 2*$pad) / 100.0
  function P($v) { return $pad + $v * $u }
  $g.FillRectangle((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(205,160,70))), 0, ($size*0.78), $size, ($size*0.22))
  $g.FillEllipse((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(168,90,32))), (P 8), (P 8), (84*$u), (84*$u))
  $g.FillEllipse((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(200,116,44))), (P 15), (P 15), (70*$u), (70*$u))
  $fur = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(236,176,80))
  $g.FillEllipse($fur, (P 26), (P 26), (48*$u), (48*$u))
  $g.FillEllipse((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(253,230,182))), (P 36), (P 50), (28*$u), (20*$u))
  $g.FillEllipse([System.Drawing.Brushes]::White, (P 33), (P 38), (11*$u), (11*$u)); $g.FillEllipse([System.Drawing.Brushes]::White, (P 56), (P 38), (11*$u), (11*$u))
  $g.FillEllipse([System.Drawing.Brushes]::Black, (P 36), (P 41), (6*$u), (6*$u)); $g.FillEllipse([System.Drawing.Brushes]::Black, (P 58), (P 41), (6*$u), (6*$u))
  $g.FillEllipse((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(211,106,106))), (P 44), (P 51), (12*$u), (8*$u))
  $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png); $g.Dispose(); $bmp.Dispose()
}
$d = $PSScriptRoot
Draw 192 6 "$d\icon-192.png"
Draw 512 16 "$d\icon-512.png"
Draw 512 70 "$d\icon-maskable-512.png"
