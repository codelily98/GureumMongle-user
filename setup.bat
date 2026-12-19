<# : GureumMongle Windows user installer
@echo off
rem GureumMongle user bootstrap
rem Copyright (c) 2026 codelily98. Proprietary license.
rem https://github.com/codelily98/GureumMongle-user/blob/main/LICENSE
setlocal EnableExtensions DisableDelayedExpansion
set "PSModulePath="
set "GM_BOOT=%~f0"
set "GM_A1=%~1"
set "GM_A2=%~2"
set "GM_A3=%~3"
set "GM_A4=%~4"
set "GM_A5=%~5"
(
    "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -ExecutionPolicy Bypass -Command "& ([ScriptBlock]::Create([IO.File]::ReadAllText($env:GM_BOOT)))"
    if errorlevel 1 (
        if not defined GM_A1 pause
        exit /b 1
    ) else ( exit /b 0 )
)
#>

$ErrorActionPreference = 'Stop'
$source = $env:GM_BOOT
$here = [IO.Path]::GetDirectoryName($source)
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$encodedFeed = 'aHR0cHM6Ly9yYXcuZ2l0aHVidXNlcmNvbnRlbnQuY29tL2NvZGVsaWx5OTgvR3VyZXVtTW9uZ2xlLXVzZXIvbWFpbg=='
$releasePattern = '\A(?:0|[1-9][0-9]*)(?:\.(?:0|[1-9][0-9]*)){2}\z'
$required = 'setup.bat','build.cmd','starter.cmd','pom.xml','scripts/user-setup.ps1','lib/starter.jar'
$folders = '.mvn','ide','lib','repository','scripts','starter','third-party'
$single = 'setup.bat','build.cmd','starter.cmd','mvnw.cmd','pom.xml','README.md','LICENSE','THIRD-PARTY-NOTICES.md'
$checkOnly = $false
$noIde = $false
$target = ''
$lock = $null
$temp = $null
$keepBackup = $false
$failed = $false

function Get-InstallPath {
    $path = if (Test-Path -LiteralPath "$here\user-kit.json") { $here } else { Join-Path $env:LOCALAPPDATA 'GureumMongle-user' }
    if ($target) { $path = $target }
    elseif (!$checkOnly -and !$noIde -and [IO.Path]::GetFileName($source) -ne 'update.bat') {
        Write-Host "  기본 설치 폴더  $path"
        $inputPath = Read-Host '설치 경로를 입력하세요. 업데이트하려면 기존 사용자 설치 폴더를 지정하세요 (기본값 Enter)'
        if ($inputPath.Trim()) { $path = $inputPath.Trim().Trim('"') }
    }
    if (![IO.Path]::IsPathRooted($path)) { $path = Join-Path $here $path }
    $path = [IO.Path]::GetFullPath($path).TrimEnd('\')
    if ($path -notmatch '^[a-z]:\\' -or $path.Contains("'") -or $path.Contains('%')) {
        throw '사용자 설치용 로컬 하위 폴더를 지정하세요. 경로에 작은따옴표와 %는 사용할 수 없습니다.'
    }
    foreach ($item in '.git','scripts\setup.ps1','.tools\gureummongle.install','.tools\gureummongle.bootstrap') {
        if (Test-Path -LiteralPath "$path\$item") { throw "개발자용 설치 또는 Git 저장소에는 설치할 수 없습니다. $path" }
    }
    if (Test-Path -LiteralPath $path) {
        $dir = Get-Item -LiteralPath $path -Force
        if (!$dir.PSIsContainer -or $dir.LinkType) { throw "설치 폴더를 확인하세요. $path" }
        if (![IO.File]::Exists("$path\user-kit.json") -and ![IO.File]::Exists("$path\.gm-initializing") -and
                (Get-ChildItem -LiteralPath $path -Force | Select-Object -First 1)) {
            throw '빈 폴더 또는 기존 구름몽글 사용자 설치 폴더를 지정하세요.'
        }
    }
    return $path
}

function Receive-File([string] $FileName, [string] $To, [long] $Limit) {
    if ($feed -match '^https?://') {
        $uri = [uri]$feed
        if (!$uri.Host -or $uri.UserInfo -or $feed -match '[?#\\]' -or ($uri.Scheme -ne 'https' -and !$uri.IsLoopback)) {
            throw '배포 주소를 확인하세요.'
        }
        $protocol = '=' + $uri.Scheme
        $url = $feed.TrimEnd('/') + '/' + $FileName
        if ($FileName -eq 'latest.json') { $url += '?t=' + [DateTimeOffset]::UtcNow.ToUnixTimeSeconds() }
        & "$env:SystemRoot\System32\curl.exe" -q --fail --silent --show-error --location --proto $protocol --proto-redir $protocol `
            --retry 2 --connect-timeout 20 --max-time 240 --max-filesize $Limit --output $To $url
        if ($LASTEXITCODE -ne 0) { throw "배포 파일 다운로드에 실패했습니다. $FileName" }
    } else {
        $from = Join-Path $feed $FileName
        if ((Get-Item -LiteralPath $from).Length -gt $Limit) { throw "배포 파일이 너무 큽니다. $FileName" }
        [IO.File]::Copy($from, $To)
    }
    if ((Get-Item -LiteralPath $To).Length -gt $Limit) { throw "배포 파일 크기를 확인하세요. $FileName" }
}

function Read-Release([string] $Path) {
    $data = [IO.File]::ReadAllText($Path, $utf8) | ConvertFrom-Json
    if ($data.format -ne 1 -or $data.version -isnot [string] -or $data.version -notmatch $releasePattern -or
            $data.sha256 -isnot [string] -or $data.sha256 -notmatch '\A[a-f0-9]{64}\z' -or
            ($data.size -isnot [int] -and $data.size -isnot [long]) -or $data.size -lt 1 -or $data.size -gt 256MB) {
        throw '배포 정보 형식이 잘못되었습니다.'
    }
    return $data
}

function Test-Kit([string] $HomePath) {
    $manifest = [IO.File]::ReadAllText("$HomePath\user-kit.json", $utf8) | ConvertFrom-Json
    if ($manifest.format -ne 1 -or $manifest.version -isnot [string] -or $manifest.version -notmatch $releasePattern -or
            $manifest.files -isnot [array]) { throw '사용자 설치본의 파일 목록을 확인하세요.' }
    $known = @{}
    foreach ($file in $manifest.files) {
        $key = $file.path
        if ($key -isnot [string] -or !$key -or $key -match '(^/|/$|//|[\\:*?"<>|\x00-\x1f]|[. ](/|$))' -or
                $known.ContainsKey($key) -or $file.sha256 -notmatch '\A[a-f0-9]{64}\z' -or
                ($key -notin $single -and ($key.Split('/')[0] -notin $folders -or !$key.Contains('/')))) {
            throw "잘못된 관리 파일 경로입니다. $key"
        }
        $known[$key] = $true
    }
    foreach ($key in $required) {
        if (!$known.ContainsKey($key)) { throw "설치 파일이 누락되었습니다. $key" }
    }
    foreach ($dir in $folders) {
        if (Test-Path -LiteralPath "$HomePath\$dir") { Assert-KitFolder $HomePath $dir $known }
    }
    foreach ($file in $manifest.files) {
        $path = "$HomePath\$($file.path)"
        if ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint -or
                (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $file.sha256) {
            throw "수정되거나 손상된 배포 파일입니다. 원본을 복구하거나 새 폴더를 사용하세요. $path"
        }
    }
    return $manifest
}

function Assert-KitFolder([string] $HomePath, [string] $Relative, [hashtable] $Known) {
    $directory = Get-Item -LiteralPath "$HomePath\$Relative" -Force
    if (!$directory.PSIsContainer -or $directory.LinkType) { throw "관리 폴더를 확인하세요. $Relative" }
    foreach ($entry in (Get-ChildItem -LiteralPath $directory.FullName -Force)) {
        $key = "$Relative/$($entry.Name)"
        if ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "연결된 파일은 지원하지 않습니다. $key" }
        if ($entry.PSIsContainer) { Assert-KitFolder $HomePath $key $Known }
        elseif (!$Known.ContainsKey($key)) { throw "추가한 파일을 설치 폴더 밖으로 옮겨 주세요. $key" }
    }
}

function Expand-Release($Latest) {
    $name = "GureumMongle-user-$($Latest.version)"
    $archive = "$temp\kit.zip"
    Receive-File "$name.zip" $archive $Latest.size
    if ((Get-Item -LiteralPath $archive).Length -ne $Latest.size -or
            (Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash -ne $Latest.sha256) {
        throw 'ZIP 크기 또는 SHA-256이 일치하지 않습니다. 설치를 중단합니다.'
    }

    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead($archive)
    try {
        $total = 0L
        if ($zip.Entries.Count -gt 20000) { throw 'ZIP 항목 수가 너무 많습니다.' }
        foreach ($entry in $zip.Entries) {
            $key = $entry.FullName
            $total += $entry.Length
            if ($total -gt 512MB -or !$key.StartsWith("$name/", [StringComparison]::Ordinal) -or
                    $key -match '(^/|//|[\\:*?"<>|\x00-\x1f]|[. ](/|$))' -or
                    $key -match '(^|/)(con|prn|aux|nul|com[1-9]|lpt[1-9])([./]|$)') {
                throw "잘못된 압축 항목입니다. $key"
            }
        }
    } finally { $zip.Dispose() }
    [IO.Compression.ZipFile]::ExtractToDirectory($archive, $temp)
    $script:incoming = "$temp\$name"
    $candidate = Test-Kit $incoming
    if ($candidate.version -cne $Latest.version) { throw 'ZIP과 배포 정보의 버전이 다릅니다.' }
    $count = @(Get-ChildItem -LiteralPath $incoming -Force -File -Recurse).Count
    if ($count -ne $candidate.files.Count + 1) { throw 'ZIP에 등록되지 않은 파일이 있습니다.' }
    return $candidate
}

function Invoke-Setup {
    $mode = if ($noIde) { '-NoIde' } else { '-CheckOnly' }
    & "$target\setup.bat" $mode
    if ($LASTEXITCODE -ne 0) { throw '설치 검증을 완료하지 못했습니다.' }
}

function Get-ManagedItems($Manifest) {
    return @('user-kit.json') + @($Manifest.files | ForEach-Object { $_.path.Split('/')[0] } | Sort-Object -Unique)
}

function Move-ManagedItem([string] $From, [string] $To, [string] $Name) {
    # Each operation stays inside the selected installation; never move the tools or workspace.
    if ($Name -notin ($folders + $single + 'user-kit.json' + 'update.bat' + '.gm-release.json')) {
        throw "허용되지 않은 교체 항목입니다. $Name"
    }
    $item = Get-Item -LiteralPath "$From\$Name" -Force
    $dest = [IO.Path]::GetFullPath("$To\$Name")
    $prefix = $target + '\'
    if ($item.LinkType -or !$item.FullName.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase) -or
            !$dest.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase) -or (Test-Path -LiteralPath $dest)) {
        throw "설치 항목의 경로 또는 충돌을 확인하세요. $Name"
    }
    if ($item.PSIsContainer) { [IO.Directory]::Move($item.FullName, $dest) }
    else { [IO.File]::Move($item.FullName, $dest) }
}

function Install-Release($Current, $Latest) {
    $backup = "$temp\previous"
    [IO.Directory]::CreateDirectory($backup) | Out-Null
    $previous = @()
    $replacement = @()
    if ($Current) { $previous = Get-ManagedItems $Current }
    if ($Current -and $Current.version -eq $Latest.version -and [IO.File]::Exists("$target\.gm-release.json")) {
        $installed = Read-Release "$target\.gm-release.json"
        if ($installed.version -ne $Latest.version -or $installed.sha256 -ne $Latest.sha256) {
            throw '같은 버전의 배포 파일이 달라졌습니다. 배포 담당자에게 확인하세요.'
        }
        Write-Host "  최신 버전 $($Current.version) 사용 중입니다. 설치 상태를 확인합니다."
        $previous = @()
        $script:incoming = $temp
    } else {
        Write-Host "  배포판 $($Latest.version) 다운로드 및 검증"
        $next = Expand-Release $Latest
        $replacement = Get-ManagedItems $next
    }

    if (Test-Path -LiteralPath "$target\update.bat") {
        if ((Get-Content -LiteralPath "$target\update.bat" -TotalCount 5 -Encoding UTF8) -cnotcontains 'rem GureumMongle user bootstrap') {
            throw '기존 update.bat을 덮어쓸 수 없습니다.'
        }
        $previous += 'update.bat'
    }
    if (Test-Path -LiteralPath "$target\.gm-release.json") { $previous += '.gm-release.json' }
    [IO.File]::Copy($source, "$incoming\update.bat")
    [IO.File]::Copy("$temp\latest.json", "$incoming\.gm-release.json")
    $replacement += 'update.bat','.gm-release.json'
    foreach ($item in $replacement) {
        if ($item -notin $previous -and (Test-Path -LiteralPath "$target\$item")) { throw "기존 파일과 충돌합니다. $item" }
    }
    $saved = @()
    $placed = @()
    $started = $false
    try {
        foreach ($item in $previous) {
            Move-ManagedItem $target $backup $item
            $saved += $item
        }
        foreach ($item in $replacement) {
            Move-ManagedItem $incoming $target $item
            $placed += $item
        }
        $started = $true
        Invoke-Setup
    } catch {
        $reason = $_.Exception.Message
        try {
            foreach ($item in $placed) { Move-ManagedItem $target $incoming $item }
            foreach ($item in $saved) { Move-ManagedItem $backup $target $item }
        } catch {
            $script:keepBackup = $true
            throw "자동 복구를 완료하지 못했습니다. 백업 위치 $backup. $reason $($_.Exception.Message)"
        }
        if ($Current -and $started) {
            Write-Host '  이전 배포 파일을 복원했습니다.'
            if (!$noIde) {
                try { Invoke-Setup } catch { Write-Warning '이전 버전의 setup.bat으로 도구를 다시 확인하세요.' }
            }
        }
        throw $reason
    }
}

try {
    $options = @(@($env:GM_A1,$env:GM_A2,$env:GM_A3,$env:GM_A4,$env:GM_A5) | Where-Object { $_ })
    for ($i = 0; $i -lt $options.Count; $i++) {
        switch ($options[$i]) {
            '-InstallPath' {
                $i++
                if ($target -or !$options[$i] -or $options[$i].StartsWith('-')) { throw '설치 경로를 지정하세요.' }
                $target = $options[$i]
            }
            '-NoIde' { $noIde = $true }
            '-CheckOnly' { $checkOnly = $true }
            default { throw 'setup.bat [-InstallPath D:\GM] [-NoIde] [-CheckOnly]' }
        }
    }
    if ($encodedFeed.StartsWith('__')) {
        $feed = 'https://raw.githubusercontent.com/codelily98/GureumMongle-user/main'
    } else {
        $feed = $utf8.GetString([Convert]::FromBase64String($encodedFeed))
    }
    Write-Host '  구름몽글 사용자용 설치 및 업데이트' -ForegroundColor Cyan
    Write-Host '  독점 라이선스 · 업무 앱 개발 및 배포 허용 · 프레임워크 자체 재배포 금지'
    Write-Host '  https://github.com/codelily98/GureumMongle-user/blob/main/LICENSE'
    $target = Get-InstallPath
    Write-Host "  설치 위치  $target"
    [IO.Directory]::CreateDirectory($target) | Out-Null
    try {
        $lock = [IO.FileStream]::new("$target\.gm-update.lock", [IO.FileMode]::CreateNew, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None, 1, [IO.FileOptions]::DeleteOnClose)
    } catch { throw '해당 폴더에서 설치가 실행 중이거나 쓰기 권한이 없습니다.' }
    $current = $null
    if ([IO.File]::Exists("$target\user-kit.json")) {
        foreach ($path in '.workspace-user\.metadata\.lock','.tools\eclipse\eclipse.exe') {
            if ([IO.File]::Exists("$target\$path")) {
                try { [IO.File]::Open("$target\$path", 'Open', 'ReadWrite', 'None').Dispose() }
                catch { throw '사용자용 Eclipse를 종료한 뒤 다시 실행하세요.' }
            }
        }
        Write-Host '  기존 배포 파일 확인'
        $current = Test-Kit $target
        Write-Host "  현재 버전  $($current.version)"
    }
    $temp = Join-Path $target ('.gm-' + [guid]::NewGuid().ToString('N').Substring(0,12))
    New-Item -ItemType Directory -Path $temp | Out-Null
    Receive-File 'latest.json' "$temp\latest.json" 16KB
    $latest = Read-Release "$temp\latest.json"
    if ($current -and [version]$current.version -gt [version]$latest.version) {
        throw '설치된 버전이 배포판보다 최신입니다. 자동으로 이전 버전으로 되돌리지 않습니다.'
    }
    if (!$current) { [IO.File]::WriteAllText("$target\.gm-initializing", 'GureumMongle') }
    Install-Release $current $latest
    if ([IO.File]::Exists("$target\.gm-initializing")) { Remove-Item -LiteralPath "$target\.gm-initializing" -Force }
    Write-Host "  구름몽글 $($latest.version) 설치 완료" -ForegroundColor Green
    Write-Host "  다음 업데이트  $target\update.bat"
    if (!$checkOnly -and !$noIde) { & "$target\ide\eclipse\launch.ps1" }
} catch {
    Write-Host "  [실패] $($_.Exception.Message)" -ForegroundColor Red
    $failed = $true
} finally {
    if ($temp -and !$keepBackup -and [IO.Directory]::Exists($temp)) {
        $folder = Get-Item -LiteralPath $temp -Force
        if ($folder.FullName -eq $temp -and $folder.Parent.FullName -eq $target -and !$folder.LinkType -and
                $folder.Name -match '^\.gm-[a-f0-9]{12}$') {
            Remove-Item -LiteralPath $temp -Force -Recurse
        }
    }
    if ($lock) { $lock.Dispose() }
}
if ($failed) { exit 1 }
exit 0
