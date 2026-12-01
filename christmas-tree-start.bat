@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set PORT=8765
set URL=http://127.0.0.1:%PORT%/christmas-tree-mobile.html
set PY=

where py >nul 2>&1
if not errorlevel 1 set PY=py
if not defined PY (
  where python >nul 2>&1
  if not errorlevel 1 set PY=python
)

echo.
echo Christmas card local server
echo Folder: %CD%
echo URL:    %URL%
echo.
echo Keep the server window open while you use the card.
echo Close that window when you are finished.
echo Gestures work offline after this page is opened.
echo.

if defined PY (
  if exist "%~dp0christmas-tree-serve.py" (
    start "Christmas tree server" /D "%~dp0" cmd /k %PY% christmas-tree-serve.py %PORT%
  ) else (
    start "Christmas tree server" /D "%~dp0" cmd /k %PY% -c "import http.server,socketserver,mimetypes,os; mimetypes.add_type('text/javascript','.js'); mimetypes.add_type('text/javascript','.mjs'); mimetypes.add_type('application/wasm','.wasm'); http.server.test(port=int(os.environ.get('PORT','8765')), bind='127.0.0.1')"
  )
  ping -n 2 127.0.0.1 >nul
  start "" "%URL%"
  echo Opened %URL%
  echo If the page is blank, wait a second and refresh.
  goto :end
)

echo Python was not found. Starting a built-in PowerShell server...
start "Christmas tree server" /D "%~dp0" powershell -NoProfile -ExecutionPolicy Bypass -Command " $p=%PORT%; $root=(Get-Location).Path; $l=New-Object System.Net.HttpListener; $l.Prefixes.Add('http://127.0.0.1:'+$p+'/'); try { $l.Start() } catch { Write-Host 'Could not start server on port %PORT%.'; Read-Host 'Press Enter to close'; exit 1 }; Write-Host ('Serving '+$root+' at http://127.0.0.1:'+$p+'/'); Write-Host 'Close this window to stop.'; while ($l.IsListening) { $c=$l.GetContext(); $path=$c.Request.Url.LocalPath.TrimStart('/'); if ([string]::IsNullOrEmpty($path)) { $path='christmas-tree-mobile.html' }; $path=$path -replace '/','\'; $full=Join-Path $root $path; if (Test-Path -LiteralPath $full -PathType Leaf) { $bytes=[IO.File]::ReadAllBytes($full); $ext=[IO.Path]::GetExtension($full).ToLower(); $mime='application/octet-stream'; if ($ext -eq '.html') { $mime='text/html; charset=utf-8' } elseif ($ext -eq '.js' -or $ext -eq '.mjs') { $mime='text/javascript' } elseif ($ext -eq '.css') { $mime='text/css' } elseif ($ext -eq '.wasm') { $mime='application/wasm' } elseif ($ext -eq '.task') { $mime='application/octet-stream' } elseif ($ext -eq '.png') { $mime='image/png' } elseif ($ext -eq '.jpg' -or $ext -eq '.jpeg') { $mime='image/jpeg' } elseif ($ext -eq '.webp') { $mime='image/webp' } elseif ($ext -eq '.svg') { $mime='image/svg+xml' }; $c.Response.ContentType=$mime; $c.Response.ContentLength64=$bytes.Length; $c.Response.OutputStream.Write($bytes,0,$bytes.Length) } else { $c.Response.StatusCode=404 }; $c.Response.Close() } "
ping -n 2 127.0.0.1 >nul
start "" "%URL%"
echo Opened %URL%

:end
echo.
pause
