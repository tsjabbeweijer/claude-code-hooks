$proj = Split-Path (Get-Location) -Leaf
$activeFile = "C:\Temp\claude_active_$proj.txt"
$timerFile = "C:\Temp\claude_session_$proj.txt"

if (-not (Test-Path $activeFile)) {
    if ((Test-Path $timerFile) -and (Get-Item $timerFile).LastWriteTime.Date -eq (Get-Date).Date) {
        $startTime = Get-Content $timerFile
        Write-Output "Open session detected for '$proj' (started $startTime). Stale /end-session or parallel window?"
    }
    (Get-Date).ToString('o') | Out-File -FilePath $timerFile -Encoding utf8
    (Get-Date).ToString('o') | Out-File -FilePath $activeFile -Encoding utf8
}
