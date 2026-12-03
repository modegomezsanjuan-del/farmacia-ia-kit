# Screen helper to explore Farmatic for the course "Farmacia en piloto automatico".
# Windows PowerShell 5.1, nothing to install. Captures go to .\trabajo (never sent);
# only the copies in .\capturas (after covering private data) go into the report.
#
#   $p = "$env:USERPROFILE\Documents\Farmatic para el curso\pantalla.ps1"   (use the real Documents path)
#   powershell -NoProfile -ExecutionPolicy Bypass -File $p -Accion Resolucion
#   ... -Accion Ventanas                         visible windows: process and exact title
#   ... -Accion Activa -Texto Farmatic           bring to front the window whose title contains the text
#   ... -Accion Libre                            LIBRE, or OCUPADO if a person touched mouse/keyboard after our last action
#   ... -Accion Captura -Nombre T2-01-menu       full screen -> trabajo\T2-01-menu.png
#   ... -Accion Teclas -Texto '%v'               SendKeys to the front window: % Alt, ^ Ctrl, + Shift, {ENTER} {ESC} {TAB} {F10} {DOWN}
#   ... -Accion Clic -X 120 -Y 45 [-Doble] [-Derecho]   screen coordinates, same as the capture pixels
#   ... -Accion ParaInforme -Nombre T2-01-menu   copy trabajo\X.png -> capturas\X.png (for the report)
#   ... -Accion Tapa -Nombre T2-01-menu -X 10 -Y 200 -Ancho 800 -Alto 300   pixelate that area in capturas\X.png (repeat for more areas)
#
# Call it from PowerShell, with each number in its own parameter (-X 120 -Y 45), never "120,45".
param(
    [ValidateSet('Resolucion', 'Ventanas', 'Activa', 'Libre', 'Captura', 'Teclas', 'Clic', 'ParaInforme', 'Tapa')]
    [string]$Accion,
    [string]$Nombre = 'captura',
    [int]$X = -1, [int]$Y = -1, [int]$Ancho = 0, [int]$Alto = 0,
    [string]$Texto = '',
    [switch]$Doble, [switch]$Derecho
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type @'
using System; using System.Text; using System.Collections.Generic; using System.Runtime.InteropServices;
public class FP {
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc p, IntPtr l);
  [DllImport("user32.dll")] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr h);
  [DllImport("user32.dll")] public static extern int GetWindowThreadProcessId(IntPtr h, out int p);
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
  [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] public static extern void mouse_event(uint f, int x, int y, int d, IntPtr e);
  [StructLayout(LayoutKind.Sequential)] public struct LII { public uint cb; public uint t; }
  [DllImport("user32.dll")] public static extern bool GetLastInputInfo(ref LII l);
  public static uint LastInput() { LII l = new LII(); l.cb = 8; GetLastInputInfo(ref l); return l.t; }
  public static List<IntPtr> Windows() {
    List<IntPtr> r = new List<IntPtr>();
    EnumWindows(delegate (IntPtr h, IntPtr l) { if (IsWindowVisible(h)) r.Add(h); return true; }, IntPtr.Zero);
    return r;
  }
  public static string Title(IntPtr h) { StringBuilder s = new StringBuilder(512); GetWindowText(h, s, 512); return s.ToString(); }
}
'@
[FP]::SetProcessDPIAware() | Out-Null   # real pixels, also with Windows scaling at 125 % or 150 %

$base = $PSScriptRoot
$trabajo = Join-Path $base 'trabajo'
$capturas = Join-Path $base 'capturas'
$marca = Join-Path $base 'trabajo\.ultima_accion'
New-Item -ItemType Directory -Force -Path $trabajo, $capturas | Out-Null

function Apunta-Accion { [IO.File]::WriteAllText($marca, [string]([uint32]([Environment]::TickCount -band 0x7FFFFFFF))) }

function Lista-Ventanas {
    foreach ($h in [FP]::Windows()) {
        $t = [FP]::Title($h)
        if (-not $t) { continue }
        $procId = 0; [FP]::GetWindowThreadProcessId($h, [ref]$procId) | Out-Null
        $proc = try { (Get-Process -Id $procId).ProcessName } catch { '?' }
        [pscustomobject]@{ Handle = $h; Proceso = $proc; Titulo = $t }
    }
}

switch ($Accion) {
    'Resolucion' {
        $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
        $g = [System.Drawing.Graphics]::FromHwnd([IntPtr]::Zero)
        "Pantalla principal: $($b.Width)x$($b.Height) pixeles, escala $([math]::Round($g.DpiX / 96 * 100)) %"
        "Pantallas: $([System.Windows.Forms.Screen]::AllScreens.Count)"
    }
    'Ventanas' { Lista-Ventanas | Format-Table Proceso, Titulo -AutoSize | Out-String -Width 300 }
    'Activa' {
        $v = Lista-Ventanas | Where-Object { $_.Titulo -like "*$Texto*" } | Select-Object -First 1
        if (-not $v) { throw "No hay ninguna ventana visible con '$Texto' en el titulo" }
        if ([FP]::IsIconic($v.Handle)) { [FP]::ShowWindow($v.Handle, 9) | Out-Null }
        (New-Object -ComObject WScript.Shell).AppActivate($v.Titulo) | Out-Null
        [FP]::SetForegroundWindow($v.Handle) | Out-Null
        Start-Sleep -Milliseconds 500
        Apunta-Accion
        "Delante: $($v.Titulo)"
    }
    'Libre' {
        $ultima = [uint32]([FP]::LastInput() -band 0x7FFFFFFF)
        $ahora = [uint32]([Environment]::TickCount -band 0x7FFFFFFF)
        $nuestra = if (Test-Path $marca) { [uint32](Get-Content $marca) } else { [uint32]0 }
        $seg = [math]::Round(($ahora - $ultima) / 1000)
        if ($ultima -gt $nuestra + 1500 -and $seg -lt 30) { "OCUPADO: alguien ha usado el raton o el teclado hace $seg s" }
        else { "LIBRE (ultimo uso del raton o el teclado hace $seg s)" }
    }
    'Captura' {
        $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
        $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.CopyFromScreen($b.Left, $b.Top, 0, 0, $bmp.Size)
        $ruta = Join-Path $trabajo "$Nombre.png"
        $bmp.Save($ruta, [System.Drawing.Imaging.ImageFormat]::Png)
        $g.Dispose(); $bmp.Dispose()
        $ruta
    }
    'Teclas' {
        if (-not $Texto) { throw 'Falta -Texto' }
        [System.Windows.Forms.SendKeys]::SendWait($Texto)
        Start-Sleep -Milliseconds 400
        Apunta-Accion
        "Teclas enviadas: $Texto"
    }
    'Clic' {
        if ($X -lt 0 -or $Y -lt 0) { throw 'Faltan -X y -Y' }
        [FP]::SetCursorPos($X, $Y) | Out-Null
        Start-Sleep -Milliseconds 150
        $abajo, $arriba = if ($Derecho) { 8, 16 } else { 2, 4 }
        $veces = if ($Doble) { 2 } else { 1 }
        for ($i = 0; $i -lt $veces; $i++) {
            [FP]::mouse_event($abajo, 0, 0, 0, [IntPtr]::Zero); [FP]::mouse_event($arriba, 0, 0, 0, [IntPtr]::Zero)
            Start-Sleep -Milliseconds 80
        }
        Start-Sleep -Milliseconds 400
        Apunta-Accion
        "Clic en $X,$Y"
    }
    'ParaInforme' {
        $origen = Join-Path $trabajo "$Nombre.png"
        if (-not (Test-Path $origen)) { throw "No existe $origen" }
        Copy-Item $origen (Join-Path $capturas "$Nombre.png") -Force
        Join-Path $capturas "$Nombre.png"
    }
    'Tapa' {
        $ruta = Join-Path $capturas "$Nombre.png"
        if (-not (Test-Path $ruta)) { throw "No existe $ruta (primero -Accion ParaInforme)" }
        if ($X -lt 0 -or $Y -lt 0 -or $Ancho -le 0 -or $Alto -le 0) { throw 'Faltan -X -Y -Ancho -Alto' }
        $orig = [System.Drawing.Bitmap]::FromFile($ruta)
        $bmp = New-Object System.Drawing.Bitmap $orig
        $orig.Dispose()
        $r = [System.Drawing.Rectangle]::Intersect((New-Object System.Drawing.Rectangle $X, $Y, $Ancho, $Alto),
                                                   (New-Object System.Drawing.Rectangle 0, 0, $bmp.Width, $bmp.Height))
        if ($r.Width -le 0 -or $r.Height -le 0) { throw 'La zona queda fuera de la captura' }
        # pixelate: shrink the area to 1/14 and draw it back big without smoothing (text becomes unreadable)
        $chica = New-Object System.Drawing.Bitmap ([math]::Max(1, [int]($r.Width / 14))), ([math]::Max(1, [int]($r.Height / 14)))
        $gc = [System.Drawing.Graphics]::FromImage($chica)
        $gc.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBilinear
        $gc.DrawImage($bmp, (New-Object System.Drawing.Rectangle 0, 0, $chica.Width, $chica.Height), $r, [System.Drawing.GraphicsUnit]::Pixel)
        $gc.Dispose()
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
        $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
        $g.DrawImage($chica, $r, (New-Object System.Drawing.Rectangle 0, 0, $chica.Width, $chica.Height), [System.Drawing.GraphicsUnit]::Pixel)
        $g.Dispose(); $chica.Dispose()
        $bmp.Save($ruta, [System.Drawing.Imaging.ImageFormat]::Png)
        $bmp.Dispose()
        "Tapado en $Nombre.png: $($r.X),$($r.Y) $($r.Width)x$($r.Height)"
    }
    default { throw 'Falta -Accion (Resolucion, Ventanas, Activa, Libre, Captura, Teclas, Clic, ParaInforme, Tapa)' }
}
