param(
    [Parameter(Mandatory = $true)][string]$InputPath,
    [string]$OutputPath = "",
    [Parameter(Mandatory = $true)][int]$X,
    [Parameter(Mandatory = $true)][int]$Y,
    [Parameter(Mandatory = $true)][int]$Width,
    [Parameter(Mandatory = $true)][int]$Height,
    [int]$LineWidth = 4,
    [string]$Color = "Red"
)

# Draw a highlight rectangle on a screenshot for uTest bug evidence.
# Usage:
#   .\annotate-red-box.ps1 -InputPath in.png -X 100 -Y 200 -Width 500 -Height 120
#   .\annotate-red-box.ps1 -InputPath in.png -OutputPath out.png -X 100 -Y 200 -Width 500 -Height 120

Add-Type -AssemblyName System.Drawing

if (-not (Test-Path -LiteralPath $InputPath)) {
    throw "Input file not found: $InputPath"
}

$src = [System.Drawing.Image]::FromFile((Resolve-Path -LiteralPath $InputPath).Path)
try {
    $bmp = New-Object System.Drawing.Bitmap($src.Width, $src.Height)
    try {
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        try {
            $g.DrawImage($src, 0, 0, $src.Width, $src.Height)
            $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromName($Color), $LineWidth)
            try {
                $g.DrawRectangle($pen, $X, $Y, $Width, $Height)
            } finally {
                $pen.Dispose()
            }
        } finally {
            $g.Dispose()
        }

        if ([string]::IsNullOrWhiteSpace($OutputPath)) {
            $dir = Split-Path -Parent (Resolve-Path -LiteralPath $InputPath).Path
            $name = [System.IO.Path]::GetFileNameWithoutExtension($InputPath)
            $ext = [System.IO.Path]::GetExtension($InputPath)
            $OutputPath = Join-Path $dir "$name-annotated$ext"
        }

        $outFull = [System.IO.Path]::GetFullPath($OutputPath)
        $outDir = Split-Path -Parent $outFull
        if (-not (Test-Path -LiteralPath $outDir)) {
            New-Item -ItemType Directory -Force -Path $outDir | Out-Null
        }
        $bmp.Save($outFull, [System.Drawing.Imaging.ImageFormat]::Png)
        Write-Output $outFull
    } finally {
        $bmp.Dispose()
    }
} finally {
    $src.Dispose()
}
