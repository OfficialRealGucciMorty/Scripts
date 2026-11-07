$browsers = @(
    "Google\Chrome",
    "Microsoft\Edge",
    "BraveSoftware\Brave-Browser",
    "Opera Software\Opera Stable",
    "Opera Software\Opera GX Stable",
    "Vivaldi",
    "Waterfox",
    "LibreWolf"
)

foreach ($b in $browsers) {
    $path = "$env:LOCALAPPDATA\$b\User Data"
    if (Test-Path $path) {
        $profiles = Get-ChildItem -Path $path -Filter "Profile*" -Directory
        $profiles += Get-ChildItem -Path $path -Filter "Default" -Directory
        foreach ($p in $profiles) {
            $targets = @("Cache", "Code Cache", "GPUCache", "Network\Cache", "Network\Code Cache", "Cookies")
            foreach ($t in $targets) {
                $targetPath = Join-Path $p.FullName $t
                if (Test-Path $targetPath) {
                    Remove-Item -Path $targetPath -Recurse -Force -ErrorAction SilentlyContinue
                }
            }
        }
    }
}

$ffProfiles = "$env:APPDATA\Mozilla\Firefox\Profiles"
if (Test-Path $ffProfiles) {
    $profiles = Get-ChildItem -Path $ffProfiles -Directory
    foreach ($p in $profiles) {
        $targets = @("cache2", "startupCache", "cookies.sqlite")
        foreach ($t in $targets) {
            $targetPath = Join-Path $p.FullName $t
            if (Test-Path $targetPath) {
                Remove-Item -Path $targetPath -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

$sysPaths = @(
    "$env:TEMP\*",
    "C:\Windows\Temp\*",
    "C:\Windows\Prefetch\*"
)

foreach ($sp in $sysPaths) {
    Remove-Item -Path $sp -Recurse -Force -ErrorAction SilentlyContinue
}

Clear-RecycleBin -Force -ErrorAction SilentlyContinue
