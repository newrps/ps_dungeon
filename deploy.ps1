# dungeon_rpg one-shot deploy: git commit/push + NAS SCP
# Usage:  .\deploy.ps1                  (auto commit message)
#         .\deploy.ps1 "fix: bug X"     (custom message)

param(
  [Parameter(Position=0)]
  [string]$Message = ""
)

$ErrorActionPreference = "Continue"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$projectDir = "C:\git\dungeon_rpg"
$nasUser = "newrps"
$nasHost = "192.168.123.110"
$nasPort = 56822
$nasPath = "/volume1/docker/dungeon_rpg"
$files   = @("index.html", "docker-compose.yml", "nginx.conf", "test.html")
$dirs    = @("oauth", "server")  # 이 디렉토리들은 통째로 SCP -r 로 업로드
# server 디렉토리가 새로 추가되거나 docker-compose.yml/nginx.conf가 바뀌면 컨테이너 재빌드/재기동 필요
$rebuild = $true

Set-Location $projectDir

Write-Host ""
Write-Host "=== dungeon_rpg deploy ===" -ForegroundColor Magenta

# 1) git init (없으면)
if (-not (Test-Path .git)) {
  Write-Host "[git] init" -ForegroundColor Yellow
  git init | Out-Null
  git branch -M main 2>$null | Out-Null
  if (-not (Test-Path .gitignore)) {
    @("*.bak", "*.swp", ".DS_Store", "deploy.log") | Out-File -FilePath .gitignore -Encoding utf8
  }
}

# 2) commit
$status = git status --porcelain
if ($status) {
  if (-not $Message) { $Message = "update $(Get-Date -Format 'yyyy-MM-dd HH:mm')" }
  Write-Host "[git] commit: $Message" -ForegroundColor Cyan
  git add -A
  git commit -m $Message | Out-Null
} else {
  Write-Host "[git] no changes" -ForegroundColor Gray
}

# 3) push (remote 있을 때만)
$remotes = git remote
if ($remotes) {
  Write-Host "[git] push" -ForegroundColor Cyan
  $branch = git rev-parse --abbrev-ref HEAD
  git push -u origin $branch
} else {
  Write-Host "[git] no remote - push skipped" -ForegroundColor Yellow
  Write-Host "       to add:  git remote add origin <URL>" -ForegroundColor DarkGray
}

# 4) NAS 배포
Write-Host "[nas] uploading to ${nasHost}:${nasPath}" -ForegroundColor Cyan
$ok = 0; $fail = 0
foreach ($f in $files) {
  if (Test-Path $f) {
    scp -O -P $nasPort -o StrictHostKeyChecking=no $f "${nasUser}@${nasHost}:${nasPath}/" 2>$null
    if ($LASTEXITCODE -eq 0) {
      Write-Host "      OK   $f" -ForegroundColor Green
      $ok++
    } else {
      Write-Host "      FAIL $f (exit $LASTEXITCODE)" -ForegroundColor Red
      $fail++
    }
  }
}
foreach ($d in $dirs) {
  if (Test-Path $d) {
    scp -O -P $nasPort -o StrictHostKeyChecking=no -r $d "${nasUser}@${nasHost}:${nasPath}/" 2>$null
    if ($LASTEXITCODE -eq 0) {
      Write-Host "      OK   $d/  (recursive)" -ForegroundColor Green
      $ok++
    } else {
      Write-Host "      FAIL $d/ (exit $LASTEXITCODE)" -ForegroundColor Red
      $fail++
    }
  }
}

# 5) NAS docker compose 재빌드/재기동 (백엔드 컨테이너 코드/이미지 변경 시)
if ($rebuild -and $fail -eq 0) {
  Write-Host "[nas] docker compose up -d --build" -ForegroundColor Cyan
  $remoteCmd = "cd $nasPath && /usr/local/bin/docker compose up -d --build"
  ssh -p $nasPort -o StrictHostKeyChecking=no "${nasUser}@${nasHost}" $remoteCmd
  if ($LASTEXITCODE -ne 0) {
    Write-Host "      compose FAIL (exit $LASTEXITCODE)" -ForegroundColor Red
  }
}

Write-Host ""
if ($fail -eq 0) {
  Write-Host "DONE  $ok files -> http://192.168.123.110:18086" -ForegroundColor Magenta
} else {
  Write-Host "DONE with errors  ok=$ok fail=$fail" -ForegroundColor Red
}
Write-Host ""
