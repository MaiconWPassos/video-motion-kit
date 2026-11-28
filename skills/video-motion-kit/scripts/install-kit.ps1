<#
.SYNOPSIS
Instala o stack completo de 19 skills de vídeo e motion (HeyGen HyperFrames 4 core + Nate Herk Edit Kit 12 sem conflitos + watch + copywriting + blender-3d-motion).

.EXAMPLE
.\install-kit.ps1 -Scope project -ProjectDir .
.\install-kit.ps1 -Scope global
.\install-kit.ps1 -Scope global -TempDir "D:\_tmp_skills_install"
#>
[CmdletBinding()]
param(
    [ValidateSet("project", "global")]
    [string]$Scope = "project",

    [string]$ProjectDir = (Get-Location).Path,

    [string]$TargetDir = "",

    [string]$Agent = "antigravity",

    [string]$TempDir = ""
)

$ErrorActionPreference = "Stop"

# Resolve skill root (parent of scripts/)
$SkillRoot = Split-Path -Parent $PSScriptRoot
$BlenderTemplate = Join-Path $SkillRoot "templates\blender-3d-motion\SKILL.md.tmpl"

# Determine destination skills folder
if ([string]::IsNullOrWhiteSpace($TargetDir)) {
    if ($Scope -eq "global") {
        $TargetDir = Join-Path $env:USERPROFILE ".gemini\config\skills"
    } else {
        $ResolvedProject = (Resolve-Path $ProjectDir).Path
        $TargetDir = Join-Path $ResolvedProject ".agents\skills"
    }
}
New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null

# Prepare isolated temporary directory (avoids exhausting tight system drives like C:)
$OwnTemp = $false
if ([string]::IsNullOrWhiteSpace($TempDir)) {
    $TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("video-motion-kit-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
    $OwnTemp = $true
}
New-Item -ItemType Directory -Path $TempDir -Force | Out-Null

$PrevTemp = $env:TEMP
$PrevTmp = $env:TMP
$env:TEMP = $TempDir
$env:TMP = $TempDir

function Copy-SkillFolder {
    param([string]$SourcePath, [string]$DestRoot, [string]$Name)
    $Dest = Join-Path $DestRoot $Name
    if (Test-Path $Dest) {
        Remove-Item $Dest -Recurse -Force
    }
    Copy-Item -Path $SourcePath -Destination $Dest -Recurse -Force
    Write-Host "  [OK] $Name -> $Dest"
}

try {
    Write-Host "=== Video Motion Kit Installer ===" -ForegroundColor Cyan
    Write-Host "Scope     : $Scope"
    Write-Host "TargetDir : $TargetDir"
    Write-Host "TempDir   : $TempDir"
    Write-Host ""

    # 1. HeyGen HyperFrames (4 core skills)
    Write-Host "[1/5] Instalando 4 skills do núcleo HeyGen (heygen-com/hyperframes)..." -ForegroundColor Yellow
    $ScopeFlag = if ($Scope -eq "global") { @("-g") } else { @() }
    $PrevLoc = Get-Location
    if ($Scope -eq "project") { Set-Location $ProjectDir }
    try {
        & npx -y skills add heygen-com/hyperframes @ScopeFlag -a $Agent --copy --skill hyperframes hyperframes-cli hyperframes-registry media-use -y
        if ($LASTEXITCODE -ne 0) { throw "Falha ao instalar heygen-com/hyperframes" }
    } finally {
        Set-Location $PrevLoc
    }

    # If custom TargetDir was passed, ensure HeyGen skills also exist there
    if ($Scope -eq "global" -and $TargetDir -ne (Join-Path $env:USERPROFILE ".gemini\config\skills")) {
        $DefaultGlobal = Join-Path $env:USERPROFILE ".gemini\config\skills"
        foreach ($core in @("hyperframes", "hyperframes-cli", "hyperframes-registry", "media-use")) {
            $srcCore = Join-Path $DefaultGlobal $core
            if (Test-Path $srcCore) { Copy-SkillFolder -SourcePath $srcCore -DestRoot $TargetDir -Name $core }
        }
    }

    # 2. Nate Herk Edit Kit (12 skills via sparse-checkout, preserving HeyGen's 3 core skills)
    Write-Host "`n[2/5] Instalando 12 skills do Nate Herk (sparse-checkout sem baixar .mp4; mantendo versão da HeyGen)..." -ForegroundColor Yellow
    $NateClone = Join-Path $TempDir "herk-edit-kit"
    if (Test-Path $NateClone) { Remove-Item $NateClone -Recurse -Force }
    git clone --depth 1 --filter=blob:none --sparse https://github.com/nateherkai/herk-edit-kit.git $NateClone
    if ($LASTEXITCODE -ne 0) { throw "Falha no clone sparse de nateherkai/herk-edit-kit" }
    git -C $NateClone sparse-checkout set .agents/skills
    if ($LASTEXITCODE -ne 0) { throw "Falha no sparse-checkout de .agents/skills" }

    $Excluded = @("hyperframes", "hyperframes-cli", "hyperframes-registry")
    Get-ChildItem (Join-Path $NateClone ".agents\skills") -Directory | Sort-Object Name | ForEach-Object {
        if ($Excluded -contains $_.Name) {
            Write-Host "  [SKIP] $($_.Name) (preservando versão da HeyGen)"
            return
        }
        Copy-SkillFolder -SourcePath $_.FullName -DestRoot $TargetDir -Name $_.Name
    }

    # 3. Brad Automates — watch
    Write-Host "`n[3/5] Instalando skill watch (bradautomates/claude-video)..." -ForegroundColor Yellow
    if ($Scope -eq "project") { Set-Location $ProjectDir }
    try {
        & npx -y skills add bradautomates/claude-video @ScopeFlag -a $Agent --copy --skill watch -y
        if ($LASTEXITCODE -ne 0) { throw "Falha ao instalar bradautomates/claude-video" }
    } finally {
        Set-Location $PrevLoc
    }
    if ($Scope -eq "global" -and $TargetDir -ne (Join-Path $env:USERPROFILE ".gemini\config\skills")) {
        $srcWatch = Join-Path (Join-Path $env:USERPROFILE ".gemini\config\skills") "watch"
        if (Test-Path $srcWatch) { Copy-SkillFolder -SourcePath $srcWatch -DestRoot $TargetDir -Name "watch" }
    }

    # 4. Corey Haines — copywriting
    Write-Host "`n[4/5] Instalando skill copywriting (coreyhaines31/marketingskills)..." -ForegroundColor Yellow
    if ($Scope -eq "project") { Set-Location $ProjectDir }
    try {
        & npx -y skills add coreyhaines31/marketingskills @ScopeFlag -a $Agent --copy --skill copywriting -y
        if ($LASTEXITCODE -ne 0) { throw "Falha ao instalar coreyhaines31/marketingskills" }
    } finally {
        Set-Location $PrevLoc
    }
    if ($Scope -eq "global" -and $TargetDir -ne (Join-Path $env:USERPROFILE ".gemini\config\skills")) {
        $srcCopy = Join-Path (Join-Path $env:USERPROFILE ".gemini\config\skills") "copywriting"
        if (Test-Path $srcCopy) { Copy-SkillFolder -SourcePath $srcCopy -DestRoot $TargetDir -Name "copywriting" }
    }

    # 5. Blender 3D procedural skill (adapted from PDF)
    Write-Host "`n[5/5] Instalando skill blender-3d-motion (template local)..." -ForegroundColor Yellow
    if (-not (Test-Path $BlenderTemplate)) {
        throw "Template não encontrado: $BlenderTemplate"
    }
    $BlenderDest = Join-Path $TargetDir "blender-3d-motion"
    New-Item -ItemType Directory -Path $BlenderDest -Force | Out-Null
    Copy-Item -Path $BlenderTemplate -Destination (Join-Path $BlenderDest "SKILL.md") -Force
    Write-Host "  [OK] blender-3d-motion -> $BlenderDest"

    # Verify all 19 skills
    Write-Host "`n=== Verificação Final (19 skills) ===" -ForegroundColor Green
    $Expected = @(
        "hyperframes", "hyperframes-cli", "hyperframes-registry", "media-use",
        "cut-mistakes", "cut-silences", "edit-video", "gsap",
        "hyperframes-video-beats", "make-a-video", "motion-showreel",
        "short-form-edit", "short-form-video", "style-library",
        "video-storytelling", "website-to-hyperframes",
        "watch", "copywriting", "blender-3d-motion"
    )
    $Missing = @()
    foreach ($s in $Expected) {
        $md = Join-Path $TargetDir "$s\SKILL.md"
        if (Test-Path $md) {
            Write-Host ("  ✓ {0}" -f $s) -ForegroundColor Green
        } else {
            Write-Host ("  ✗ {0} (AUSENTE)" -f $s) -ForegroundColor Red
            $Missing += $s
        }
    }

    if ($Missing.Count -gt 0) {
        throw "Skills ausentes após instalação: $($Missing -join ', ')"
    }
    Write-Host "`nConcluído! Todas as 19 skills foram instaladas em: $TargetDir" -ForegroundColor Cyan
} finally {
    $env:TEMP = $PrevTemp
    $env:TMP = $PrevTmp
    if ($OwnTemp -and (Test-Path $TempDir)) {
        Remove-Item $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
