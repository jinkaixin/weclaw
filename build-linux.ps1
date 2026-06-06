# build-linux.ps1 - cross-compile a Linux/amd64 weclaw binary from Windows.
# Usage (run from anywhere):
#   .\build-linux.ps1
# If script execution is blocked:
#   powershell -ExecutionPolicy Bypass -File .\build-linux.ps1
$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

# Version label: <branch>-<short-sha>, with -dirty when the work tree has uncommitted changes.
$sha    = (git rev-parse --short HEAD).Trim()
$branch = (git rev-parse --abbrev-ref HEAD).Trim()
$dirty  = if (git status --porcelain) { "-dirty" } else { "" }
$ver    = "$branch-$sha$dirty"

$out = "weclaw_linux_amd64"

$env:GOOS = "linux"
$env:GOARCH = "amd64"
$env:CGO_ENABLED = "0"
try {
    go build -trimpath `
        -ldflags "-s -w -X github.com/fastclaw-ai/weclaw/cmd.Version=$ver" `
        -o $out .
    Write-Host "OK  built $out  (version=$ver)" -ForegroundColor Green
    Write-Host "Next: scp $out user@host:/tmp/weclaw_new" -ForegroundColor Cyan
}
finally {
    Remove-Item Env:GOOS, Env:GOARCH, Env:CGO_ENABLED -ErrorAction SilentlyContinue
}
