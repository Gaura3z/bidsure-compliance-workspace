param([string]$Root = (Join-Path $PSScriptRoot '..'))
Add-Type -AssemblyName System.Drawing
$source = Join-Path $Root 'docs/screenshots'
$destination = Join-Path $source 'annotated'
[System.IO.Directory]::CreateDirectory($destination) | Out-Null
$items = @(
  @{File='01-dashboard'; Label='01  Dashboard | Open the tender creation flow'; Start=@(1110,292); End=@(1160,258)},
  @{File='02-tenders'; Label='02  Tenders | Open a package in the workbench'; Start=@(532,578); End=@(571,559)},
  @{File='03-evaluation'; Label='03  Compliance matrix | Inspect evidence per clause'; Start=@(1200,910); End=@(1260,914)},
  @{File='04-audit'; Label='04  Audit trail | Filter the event timeline'; Start=@(475,350); End=@(441,332)},
  @{File='05-adapters'; Label='05  Source adapters | Review simulated source modes'; Start=@(770,305); End=@(893,282)},
  @{File='06-create-tender'; Label='06  Tender creation | Step through details and clauses'; Start=@(1065,696); End=@(1013,677)},
  @{File='07-findings'; Label='07  Findings | Review the evidence summary'; Start=@(1100,858); End=@(1030,850)}
)
foreach ($item in $items) {
  $original = [System.Drawing.Image]::FromFile((Join-Path $source ($item.File + '.png')))
  $banner = 52
  $canvas = [System.Drawing.Bitmap]::new($original.Width, ($original.Height + $banner))
  $graphics = [System.Drawing.Graphics]::FromImage($canvas)
  $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $graphics.Clear([System.Drawing.Color]::FromArgb(15,23,42))
  $graphics.DrawImage($original, 0, $banner, $original.Width, $original.Height)
  $font = [System.Drawing.Font]::new('Arial', 16, [System.Drawing.FontStyle]::Bold)
  $white = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::White)
  $graphics.DrawString($item.Label, $font, $white, 18, 12)
  $x1 = [double]$item.Start[0]; $y1 = [double]$item.Start[1] + $banner
  $x2 = [double]$item.End[0]; $y2 = [double]$item.End[1] + $banner
  $angle = [Math]::Atan2($y2-$y1, $x2-$x1)
  $baseX = $x2 - 18*[Math]::Cos($angle); $baseY = $y2 - 18*[Math]::Sin($angle)
  $outline = [System.Drawing.Pen]::new([System.Drawing.Color]::White, 9)
  $pen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(234,88,12), 5)
  $graphics.DrawLine($outline, [float]$x1,[float]$y1,[float]$baseX,[float]$baseY)
  $graphics.DrawLine($pen, [float]$x1,[float]$y1,[float]$baseX,[float]$baseY)
  $points = [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new($x2,$y2),
    [System.Drawing.PointF]::new(($baseX + 10*[Math]::Sin($angle)),($baseY - 10*[Math]::Cos($angle))),
    [System.Drawing.PointF]::new(($baseX - 10*[Math]::Sin($angle)),($baseY + 10*[Math]::Cos($angle)))
  )
  $brush = [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(234,88,12))
  $graphics.FillPolygon($brush, $points)
  $canvas.Save((Join-Path $destination ($item.File + '.png')), [System.Drawing.Imaging.ImageFormat]::Png)
  $brush.Dispose(); $pen.Dispose(); $outline.Dispose(); $white.Dispose(); $font.Dispose()
  $graphics.Dispose(); $canvas.Dispose(); $original.Dispose()
}

