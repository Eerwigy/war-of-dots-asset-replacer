param(
  [switch]$NoSkin,
  [string]$Folder = "./assets",
  [ValidateRange(1, 200)][int]$WaitTime = 10,
  [switch]$h
)

if ($h) {
  Write-Host "War of Dots asset replacer"
  Write-Host "Options:" -ForegroundColor cyan
  Write-Host "  -h: Display help message"
  Write-Host "  -NoSkin: Launch the game normally with default assets"
  Write-Host "  -Folder: select a folder to use for replacement assets (default ./assets)"
  Write-Host "  -WaitTime: Time to wait for the game to launch before replacing the assets"
  Write-Host "             Increase this value if you have a slow computer (default 10)"
  exit
}

$WoDPath = "C:\Program Files (x86)\Steam\steamapps\common\War of Dots\assets"
$BackUpPath = "./backup"
$GameId = "3902430"

if (Test-Path $BackUpPath) {
  Write-Host "Restoring original assets to prevent file corruption detection" -ForegroundColor cyan
  Copy-Item "$BackUpPath/*" $WoDPath -Force -Recurse -Verbose
} else {
  Write-Host "Saving original assets to back up" -ForegroundColor cyan
  mkdir $BackUpPath
  Copy-Item "$WodPath/*" $BackUpPath -Force -Recurse -Verbose
}

Write-Host "Launching War of Dots"  -ForegroundColor cyan
Start-Process "steam://rungameid/$GameID"

if ($NoSkin) { exit }

Write-Host "Waiting $WaitTime seconds ..."
Start-Sleep -Seconds $WaitTime

if (Test-Path $Folder) {
  Write-Host "Adding custom assets" -ForegroundColor cyan
  Copy-Item "$Folder/*" $WoDPath -Force -Recurse -Verbose
} else {
  Write-Host "Error: Folder not found, using default assets" red
  exit
}

Write-Host "Completed :D" -ForegroundColor green
