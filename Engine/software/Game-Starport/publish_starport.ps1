# Starport Cleanup - Windows Release Packager
# Place this script next to CMakeLists.txt and double-click publish_starport.cmd.
# Supports Windows PowerShell 5.1 / PowerShell 7, Visual Studio 2022 x64.
param(
    [string]$Version = "",
    [switch]$RunTests,
    [switch]$SkipTests
)

$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
$shouldRunTests = $RunTests -and (-not $SkipTests)

function Require-File([string]$Path, [string]$Description) {
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw ("找不到{0}：{1}" -f $Description, $Path)
    }
}

function Run-Checked([string]$Title, [string]$Program, [string[]]$Arguments) {
    Write-Host ("`n== {0} ==" -f $Title) -ForegroundColor Cyan
    & $Program @Arguments | Out-Host
    if ($LASTEXITCODE -ne 0) {
        throw ("{0} 失败，退出代码：{1}" -f $Title, $LASTEXITCODE)
    }
}


# Asset conversion is optional for an unchanged downloaded project.  Zip tools
# and Windows extraction may change timestamps, so never use mtime to decide.
$assetManifestPath = Join-Path $projectRoot 'tools\rgb565_assets.sha256'
$assetHashes = @{}
$assetInputs = @(
    'assets/attack_fx/armored_shield.png',
    'assets/attack_fx/blast_explosion.png',
    'assets/attack_fx/bolt.png',
    'assets/attack_fx/bolt_blast.png',
    'assets/attack_fx/bolt_impact.png',
    'assets/attack_fx/bolt_pierce.png',
    'assets/attack_fx/divine_feather.png',
    'assets/attack_fx/drone.png',
    'assets/attack_fx/drone_impact.png',
    'assets/attack_fx/explosion.png',
    'assets/attack_fx/plasma_field.png',
    'assets/attack_fx/sprinter_warning.png',
    'assets/attack_fx/wave_112.png',
    'assets/attack_fx/wave_48.png',
    'assets/attack_fx/wave_64.png',
    'assets/attack_fx/wave_80.png',
    'assets/attack_fx/wave_96.png',
    'assets/backgrounds/starport_bg.png',
    'assets/boss/boss_bullets.png',
    'assets/boss/boss_laser_fx.png',
    'assets/boss/huishi_r4/approved/huishi_arcs_192_60f.png',
    'assets/boss/huishi_r4/approved/huishi_body_128_60f.png',
    'assets/boss/huishi_r4/approved/huishi_glow_64_60f.png',
    'assets/boss/huishi_r4/approved/huishi_mist_192_60f.png',
    'assets/boss/huishi_r4/runtime/arcs_packed.png',
    'assets/boss/huishi_r4/runtime/body_packed.png',
    'assets/boss/huishi_r4/runtime/glow_packed.png',
    'assets/boss/huishi_r4/runtime/manifest.json',
    'assets/boss/huishi_r4/runtime/mist_packed.png',
    'assets/boss/jade_v56/boss_ui.png',
    'assets/boss/jade_v56/boss_ui.rgb565',
    'assets/boss/jade_v56/manifest.json',
    'assets/boss/jade_v56/projectiles_baked.png',
    'assets/boss/jade_v56/projectiles_baked.rgb565',
    'assets/boss/jade_v56/projectiles_native.png',
    'assets/enemies/armored_mech_idle.png',
    'assets/enemies/armored_mech_laser.png',
    'assets/enemies/armored_mech_warning.png',
    'assets/enemies/armored_walk.png',
    'assets/enemies/chaser_walk.png',
    'assets/enemies/sprinter_walk.png',
    'assets/enemies/stealth_cloak_in.png',
    'assets/enemies/stealth_cloak_out.png',
    'assets/enemies/stealth_states.png',
    'assets/enemies/stealth_walk.png',
    'assets/map/facility_prefabs_6x80.png',
    'assets/map/facility_prefabs_6x160.png',
    'assets/map/totems_6x160.png',
    'assets/map/contact_shadows_224x128.png',
    'assets/map/floor_tile_512.png',
    'assets/player/player_dash_fx_64.png',
    'assets/player/player_death_32.png',
    'assets/player/player_hurt_32.png',
    'assets/player/player_idle_32.png',
    'assets/player/player_run_32.png',
    'assets/player/player_shoot_32.png',
    'assets/player/player_walk_32.png',
    'assets/source/boss_bullets_concept.png',
    'assets/source/fonts/LICENSE-OFL.txt',
    'assets/source/fonts/LICENSES/ark-pixel/OFL.txt',
    'assets/source/fonts/LICENSES/cubic-11/OFL.txt',
    'assets/source/fonts/LICENSES/galmuri/LICENSE.txt',
    'assets/source/fonts/fusion-pixel-12px-proportional-zh_hans.ttf',
    'assets/source/title_widescreen_concept.png',
    'assets/source/upgrade_frames_generated.png',
    'assets/source/v27_attack_baselines/blast_explosion.png',
    'assets/source/v55_projectiles/bolt.png',
    'assets/source/v55_projectiles/bolt_blast.png',
    'assets/source/v55_projectiles/bolt_pierce.png',
    'assets/source/v55_projectiles/divine_feather.png',
    'assets/title/starport_title_bg.png',
    'assets/ui/gushu_hud_960.png',
    'assets/ui/gushu_labels.png',
    'assets/ui/gushu_talismans.png',
    'assets/ui/gushu_upgrade_atlas.png',
    'assets/ui/hud_v35_bronze_frame.png',
    'assets/ui/hud_v43_talismans.png',
    'assets/ui/ui_components.png',
    'assets/ui/upgrade_icons.png',
    'assets/ui/upgrade_relic_atlas.png',
    'assets/ui/v56_menus/dim.png',
    'assets/ui/v56_menus/dim.rgb565',
    'assets/ui/v56_menus/manifest.json',
    'assets/ui/v56_menus/panel.png',
    'assets/ui/v56_menus/panel.rgb565',
    'include/sp/boss_jade_art.h',
    'include/sp/gushu_labels.h',
    'include/sp/huishi_r4_layout.h',
    'include/sp/huishi_r4_timing.h',
    'include/sp/session_menu_art.h',
    'platform/pc/armored_mech.h',
    'platform/pc/attack_fx.h',
    'platform/pc/background_art.h',
    'platform/pc/boss_laser_fx.h',
    'platform/pc/enemy_sprites.h',
    'platform/pc/gushu_bolt.h',
    'platform/pc/gushu_bolt_blast.h',
    'platform/pc/gushu_bolt_pierce.h',
    'platform/pc/gushu_boss_ui.h',
    'platform/pc/gushu_bullets.h',
    'platform/pc/gushu_divine_feather.h',
    'platform/pc/gushu_hud.h',
    'platform/pc/gushu_labels.h',
    'platform/pc/gushu_session_dim.h',
    'platform/pc/gushu_session_panel.h',
    'platform/pc/gushu_talismans.h',
    'platform/pc/gushu_title.h',
    'platform/pc/gushu_upgrades.h',
    'platform/pc/huishi_r4_arcs.h',
    'platform/pc/huishi_r4_body.h',
    'platform/pc/huishi_r4_glow.h',
    'platform/pc/huishi_r4_mist.h',
    'platform/pc/infinite_map_art.h',
    'platform/pc/player_anim.h',
    'platform/pc/player_dash_fx.h',
    'platform/pc/stealth_sprites.h',
    'platform/pc/ui_art.h'
)

function Relative-AssetPath([string]$Relative) {
    return (Join-Path $projectRoot ($Relative.Replace('/', '\')))
}

function Read-AssetManifest {
    $script:assetHashes = @{}
    if (-not (Test-Path -LiteralPath $assetManifestPath -PathType Leaf)) {
        Write-Host '未找到 RGB565 素材校验清单，需重新转换以建立可信基线。' -ForegroundColor Yellow
        return
    }
    foreach ($line in (Get-Content -LiteralPath $assetManifestPath)) {
        if ($line -match '^([0-9a-fA-F]{64})  ([a-zA-Z0-9_./-]+)$') {
            $script:assetHashes[$Matches[2]] = $Matches[1].ToUpperInvariant()
        }
    }
}

function Test-AssetGroupCurrent([string[]]$RelativeFiles) {
    foreach ($relative in $RelativeFiles) {
        $path = Relative-AssetPath $relative
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return $false }
        if (-not $assetHashes.ContainsKey($relative)) { return $false }
        $actualHash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        if ($actualHash -ne $assetHashes[$relative]) { return $false }
    }
    return $true
}

function Write-AssetManifest {
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $lines.Add('# SHA256 of source PNGs AND matching generated RGB565 headers; do not edit by hand')
    foreach ($relative in $assetInputs) {
        $path = Relative-AssetPath $relative
        Require-File $path 'RGB565 素材或对应头文件'
        $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
        $lines.Add(('{0}  {1}' -f $hash, $relative))
    }
    $tmp = $assetManifestPath + '.tmp'
    [System.IO.File]::WriteAllLines($tmp, [string[]]$lines.ToArray(), [System.Text.Encoding]::ASCII)
    Move-Item -LiteralPath $tmp -Destination $assetManifestPath -Force
    Write-Host 'RGB565 素材校验清单已更新。' -ForegroundColor Green
}

function Find-WorkingPython {
    # -I ignores PYTHONHOME/PYTHONPATH and user site customizations. Try
    # both launchers, because the first Python on PATH may be broken.
    $candidates = @()
    $py = Get-Command py.exe -ErrorAction SilentlyContinue
    if ($py) { $candidates += @{ Program = $py.Source; Prefix = @('-3', '-I') } }
    $python = Get-Command python.exe -ErrorAction SilentlyContinue
    if ($python) { $candidates += @{ Program = $python.Source; Prefix = @('-I') } }
    foreach ($candidate in $candidates) {
        $checkArgs = @($candidate.Prefix) + @('-c', 'import sys, enum, argparse; from PIL import Image; print(sys.executable)')
        try {
            $null = & $candidate.Program @checkArgs 2>$null
            if ($LASTEXITCODE -eq 0) { return $candidate }
        } catch {
            # Try the next interpreter, rather than assuming the first works.
        }
    }
    throw 'PNG 确实发生变更，但本机 Python 环境不完整或缺少 Pillow（例如 D:\Lib 中缺 enum）。请修复/重装官方 Python 3，并执行 py -3 -m pip install pillow；然后重试。未修改素材时无需 Python。'
}

function Convert-AssetGroup([string]$Title, [string[]]$RelativeFiles, [string]$Converter, [string[]]$ConverterArgs) {
    if (Test-AssetGroupCurrent $RelativeFiles) {
        Write-Host ("{0}：PNG 与 RGB565 已匹配，直接使用内置头文件（无需 Python）。" -f $Title)
        return $false
    }
    Require-File $Converter 'RGB565 转换脚本'
    $candidate = Find-WorkingPython
    $argsForPython = @($candidate.Prefix) + @($Converter) + @($ConverterArgs)
    Run-Checked $Title $candidate.Program $argsForPython
    return $true
}

function Find-VS2022 {
    $pf86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')
    $candidatePaths = @()
    if ($pf86) {
        $vswhere = Join-Path $pf86 'Microsoft Visual Studio\Installer\vswhere.exe'
        if (Test-Path -LiteralPath $vswhere -PathType Leaf) {
            $vsFromWhere = & $vswhere -latest -version '[17.0,18.0)' -products '*' -requires 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64' -property installationPath
            if ($LASTEXITCODE -eq 0 -and $vsFromWhere) {
                $candidatePaths += ($vsFromWhere | Select-Object -First 1)
            }
        }
    }
    $pf = [Environment]::GetEnvironmentVariable('ProgramFiles')
    if ($pf) {
        foreach ($edition in @('Community', 'Professional', 'Enterprise', 'BuildTools')) {
            $candidatePaths += (Join-Path $pf ("Microsoft Visual Studio\2022\{0}" -f $edition))
        }
    }
    foreach ($candidate in $candidatePaths) {
        if (-not $candidate) { continue }
        $vc = Join-Path $candidate 'VC\Tools\MSVC'
        if (Test-Path -LiteralPath $vc -PathType Container) { return $candidate }
    }
    return $null
}

function Find-CMake([string]$VSRoot) {
    $cmd = Get-Command cmake.exe -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    if ($VSRoot) {
        $inVS = Join-Path $VSRoot 'Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin\cmake.exe'
        if (Test-Path -LiteralPath $inVS -PathType Leaf) { return $inVS }
    }
    throw '没有找到 CMake。请在 VS Installer 中安装“使用 C++ 的桌面开发”和 CMake 工具，或者将 CMake 加入 PATH。'
}

function Get-NextVersion([string]$LastVersionFile, [string]$CMakeList, [string]$Requested) {
    if ($Requested) {
        if ($Requested -notmatch '^\d+\.\d+\.\d+$') {
            throw '自定义版本号请使用 0.2.0 这样的格式；不需要输入 v 前缀。'
        }
        return $Requested
    }
    if (Test-Path -LiteralPath $LastVersionFile -PathType Leaf) {
        $last = (Get-Content -LiteralPath $LastVersionFile -Raw).Trim()
        if ($last -notmatch '^\d+\.\d+\.\d+$') {
            throw ("版本文件内容错误：{0}，请修正或删除 dist\release-version.txt" -f $last)
        }
        $parts = $last.Split('.')
        $patch = [int]::Parse($parts[2]) + 1
        return ("{0}.{1}.{2}" -f $parts[0], $parts[1], $patch)
    }
    $cmakeText = Get-Content -LiteralPath $CMakeList -Raw
    if ($cmakeText -match '(?i)\bproject\s*\([^\)]*?\bVERSION\s+(\d+\.\d+\.\d+)') {
        return $Matches[1]
    }
    return '0.1.0'
}

try {
    Write-Host 'Starport Cleanup - 一键编译与发布（SHA256 素材校验版）' -ForegroundColor Green
    if ($SkipTests) {
        Write-Host '检测到旧参数 -SkipTests；当前脚本默认就是快速发布模式。若要完整测试，请改用 -RunTests。' -ForegroundColor Yellow
    }
    Require-File (Join-Path $projectRoot 'CMakeLists.txt') 'CMakeLists.txt（请把脚本放在 starport 项目根目录）'

    # Fail fast if a source ZIP was packed without its asset converters.
    # CTest exercises these converters even when pre-generated textures are current.
    foreach ($relativeTool in @(
        'tools\png_to_rgb565_header.py',
        'tools\build_player_animations_header.py',
        'tools\build_boss_laser_fx_header.py',
        'tools\build_player_dash_header.py',
        'tools\build_background_header.py',
        'tools\build_infinite_map_header.py',
        'tools\build_attack_fx_header.py',
        'tools\build_enemy_sprites_header.py',
        'tools\build_stealth_header.py',
        'tools\build_armored_mech_header.py',
        'tools\build_title_assets_header.py',
        'tools\build_gushu_runtime_assets.py',
        'tools\build_huishi_r4_runtime.py',
        'tools\build_ui_header.py',
        'tools\rgb565_sprites.py'
    )) {
        Require-File (Join-Path $projectRoot $relativeTool) '工程必需的 RGB565 转换工具（请使用完整工程 ZIP）'
    }


    $vsRoot = Find-VS2022
    if (-not $vsRoot) {
        throw '未找到包含 MSVC 工具链的 Visual Studio 2022。请确认 VS 2022 已安装“使用 C++ 的桌面开发”组件。'
    }
    Write-Host ("Visual Studio：{0}" -f $vsRoot)
    $cmakeExe = Find-CMake $vsRoot
    $ctestExe = Join-Path (Split-Path -Parent $cmakeExe) 'ctest.exe'
    if ($shouldRunTests -and -not (Test-Path -LiteralPath $ctestExe -PathType Leaf)) {
        $ctestCmd = Get-Command ctest.exe -ErrorAction SilentlyContinue
        if ($ctestCmd) { $ctestExe = $ctestCmd.Source }
        else { throw '找不到 CTest，无法运行发布前测试。' }
    }

    # The complete ZIP ships verified prebuilt RGB565 headers.  These SHA256
    # checks are independent of extraction timestamps and broken Python paths.
    # Changed PNGs NEVER silently fall back to stale generated C textures.
    Read-AssetManifest
    $convertedAny = $false
    $playerFiles = @(
        'assets/player/player_idle_32.png', 'assets/player/player_walk_32.png',
        'assets/player/player_run_32.png', 'assets/player/player_shoot_32.png',
        'assets/player/player_hurt_32.png', 'assets/player/player_death_32.png',
        'platform/pc/player_anim.h')
    if (Convert-AssetGroup '更新主角六套动画 RGB565' $playerFiles (Join-Path $projectRoot 'tools\build_player_animations_header.py') @(
        '--assets-dir', (Relative-AssetPath 'assets/player'),
        '--output', (Relative-AssetPath 'platform/pc/player_anim.h'))) {
        $convertedAny = $true
    }
    $r4Files = @(
        'assets/boss/huishi_r4/runtime/manifest.json',
        'assets/boss/huishi_r4/approved/huishi_arcs_192_60f.png',
        'assets/boss/huishi_r4/approved/huishi_body_128_60f.png',
        'assets/boss/huishi_r4/approved/huishi_glow_64_60f.png',
        'assets/boss/huishi_r4/approved/huishi_mist_192_60f.png',
        'assets/boss/huishi_r4/runtime/arcs_packed.png',
        'assets/boss/huishi_r4/runtime/body_packed.png',
        'assets/boss/huishi_r4/runtime/glow_packed.png',
        'assets/boss/huishi_r4/runtime/mist_packed.png',
        'include/sp/huishi_r4_layout.h',
        'include/sp/huishi_r4_timing.h',
        'platform/pc/huishi_r4_arcs.h',
        'platform/pc/huishi_r4_body.h',
        'platform/pc/huishi_r4_glow.h',
        'platform/pc/huishi_r4_mist.h'
    )
    if (Convert-AssetGroup '更新四层晦蚀 RGB565' $r4Files (Join-Path $projectRoot 'tools\build_huishi_r4_runtime.py') @()) { $convertedAny = $true }
    $gushuFiles = @(
    'assets/attack_fx/bolt.png',
    'assets/attack_fx/bolt_blast.png',
    'assets/attack_fx/bolt_pierce.png',
    'assets/attack_fx/divine_feather.png',
    'assets/boss/boss_bullets.png',
    'assets/boss/jade_v56/boss_ui.png',
    'assets/boss/jade_v56/boss_ui.rgb565',
    'assets/boss/jade_v56/manifest.json',
    'assets/boss/jade_v56/projectiles_baked.png',
    'assets/boss/jade_v56/projectiles_baked.rgb565',
    'assets/boss/jade_v56/projectiles_native.png',
    'assets/source/boss_bullets_concept.png',
    'assets/source/fonts/LICENSE-OFL.txt',
    'assets/source/fonts/fusion-pixel-12px-proportional-zh_hans.ttf',
    'assets/source/title_widescreen_concept.png',
    'assets/source/upgrade_frames_generated.png',
    'assets/source/v55_projectiles/bolt.png',
    'assets/source/v55_projectiles/bolt_blast.png',
    'assets/source/v55_projectiles/bolt_pierce.png',
    'assets/source/v55_projectiles/divine_feather.png',
    'assets/title/starport_title_bg.png',
    'assets/ui/gushu_hud_960.png',
    'assets/ui/gushu_labels.png',
    'assets/ui/gushu_talismans.png',
    'assets/ui/gushu_upgrade_atlas.png',
    'assets/ui/hud_v35_bronze_frame.png',
    'assets/ui/hud_v43_talismans.png',
    'assets/ui/upgrade_relic_atlas.png',
    'assets/ui/v56_menus/dim.png',
    'assets/ui/v56_menus/dim.rgb565',
    'assets/ui/v56_menus/manifest.json',
    'assets/ui/v56_menus/panel.png',
    'assets/ui/v56_menus/panel.rgb565',
    'include/sp/boss_jade_art.h',
    'include/sp/gushu_labels.h',
    'include/sp/session_menu_art.h',
    'platform/pc/gushu_bolt.h',
    'platform/pc/gushu_bolt_blast.h',
    'platform/pc/gushu_bolt_pierce.h',
    'platform/pc/gushu_boss_ui.h',
    'platform/pc/gushu_bullets.h',
    'platform/pc/gushu_divine_feather.h',
    'platform/pc/gushu_hud.h',
    'platform/pc/gushu_labels.h',
    'platform/pc/gushu_session_dim.h',
    'platform/pc/gushu_session_panel.h',
    'platform/pc/gushu_talismans.h',
    'platform/pc/gushu_title.h',
    'platform/pc/gushu_upgrades.h'
)
    if (Convert-AssetGroup '更新古蜀方向弹、标题与中文界面' $gushuFiles (Join-Path $projectRoot 'tools\build_gushu_runtime_assets.py') @()) { $convertedAny = $true }
    $playerDashFiles = @('assets/player/player_dash_fx_64.png', 'platform/pc/player_dash_fx.h')
    if (Convert-AssetGroup '更新角色闪现冲刺 RGB565' $playerDashFiles (Join-Path $projectRoot 'tools\build_player_dash_header.py') @()) {
        $convertedAny = $true
    }
    $bossLaserFiles = @('assets/boss/boss_laser_fx.png', 'platform/pc/boss_laser_fx.h')
    if (Convert-AssetGroup '更新 Boss 激光特效 RGB565' $bossLaserFiles (Join-Path $projectRoot 'tools\build_boss_laser_fx_header.py') @()) {
        $convertedAny = $true
    }
    $mapFiles = @('assets/map/floor_tile_512.png',
                 'assets/map/facility_prefabs_6x160.png', 'assets/map/totems_6x160.png',
                 'assets/map/contact_shadows_224x128.png', 'platform/pc/infinite_map_art.h')
    if (Convert-AssetGroup '更新无限地图 RGB565' $mapFiles (Join-Path $projectRoot 'tools\build_infinite_map_header.py') @()) {
        $convertedAny = $true
    }
    $backgroundFiles = @('assets/backgrounds/starport_bg.png', 'platform/pc/background_art.h')
    if (Convert-AssetGroup '更新背景贴图 RGB565' $backgroundFiles (Join-Path $projectRoot 'tools\build_background_header.py') @(
        (Relative-AssetPath 'assets/backgrounds/starport_bg.png'), (Relative-AssetPath 'platform/pc/background_art.h'))) {
        $convertedAny = $true
    }
    $fxFiles = @(
        'assets/attack_fx/drone.png',
        'assets/attack_fx/bolt_impact.png', 'assets/attack_fx/drone_impact.png',
        'assets/attack_fx/explosion.png', 'assets/attack_fx/wave_48.png',
        'assets/attack_fx/wave_64.png', 'assets/attack_fx/wave_80.png',
        'assets/attack_fx/wave_96.png', 'assets/attack_fx/wave_112.png',
        'assets/attack_fx/sprinter_warning.png', 'assets/attack_fx/armored_shield.png',
        'assets/attack_fx/blast_explosion.png', 'assets/attack_fx/plasma_field.png',
        'platform/pc/attack_fx.h'
    )
    # Derive the count and required filenames from $fxFiles instead of keeping
    # a hard-coded count: V7E ships 14 attack/overlay PNG sheets total.
    $expectedFxPngs = @(($fxFiles + $gushuFiles) | Where-Object { $_ -like 'assets/attack_fx/*.png' } | Sort-Object -Unique)
    $fxDirectory = Join-Path $projectRoot 'assets\attack_fx'
    $actualFxCount = @(Get-ChildItem -LiteralPath $fxDirectory -Filter '*.png' -File).Count
    if ($actualFxCount -ne $expectedFxPngs.Count) {
        throw ("攻击特效精灵表数量不正确，应有 {0} 张 PNG，实际找到 {1} 张。" -f $expectedFxPngs.Count, $actualFxCount)
    }
    foreach ($fxPng in $expectedFxPngs) {
        Require-File (Relative-AssetPath $fxPng) '攻击特效精灵 PNG'
    }
    if (Convert-AssetGroup '更新攻击特效 RGB565' $fxFiles (Join-Path $projectRoot 'tools\build_attack_fx_header.py') @()) {
        $convertedAny = $true
    }
    $enemyFiles = @(
        'assets/enemies/chaser_walk.png', 'assets/enemies/sprinter_walk.png',
        'assets/enemies/armored_walk.png', 'platform/pc/enemy_sprites.h'
    )
    if (Convert-AssetGroup '更新敌人动画 RGB565' $enemyFiles (Join-Path $projectRoot 'tools\build_enemy_sprites_header.py') @()) {
        $convertedAny = $true
    }
    $armoredFiles = @(
        'assets/enemies/armored_mech_idle.png',
        'assets/enemies/armored_mech_warning.png',
        'assets/enemies/armored_mech_laser.png',
        'platform/pc/armored_mech.h'
    )
    if (Convert-AssetGroup '更新重装机甲 RGB565' $armoredFiles (Join-Path $projectRoot 'tools\build_armored_mech_header.py') @()) {
        $convertedAny = $true
    }
    $stealthFiles = @(
        'assets/enemies/stealth_walk.png', 'assets/enemies/stealth_states.png',
        'assets/enemies/stealth_cloak_in.png', 'assets/enemies/stealth_cloak_out.png',
        'platform/pc/stealth_sprites.h'
    )
    if (Convert-AssetGroup '更新潜行机蛛 RGB565' $stealthFiles (Join-Path $projectRoot 'tools\build_stealth_header.py') @()) {
        $convertedAny = $true
    }
    # Native pixel-art UI textures are pre-generated; regenerate only when
    # a user actually edits either PNG or its embedded RGB565 header.
    $uiFiles = @(
        'assets/ui/ui_components.png',
        'assets/ui/upgrade_icons.png',
        'platform/pc/ui_art.h'
    )
    if (Convert-AssetGroup '更新原生 UI 贴图 RGB565' $uiFiles (Join-Path $projectRoot 'tools\build_ui_header.py') @()) {
        $convertedAny = $true
    }
    if ($convertedAny) { Write-AssetManifest }

    # Use a dedicated build directory to avoid conflicts with build-anim/build-vs-fixed.
    $buildDir = Join-Path $projectRoot 'build-release-vs2022'
    Run-Checked '配置 Windows x64 Release 工程' $cmakeExe @(
        '-S', $projectRoot, '-B', $buildDir,
        '-G', 'Visual Studio 17 2022', '-A', 'x64'
    )
    if ($shouldRunTests) {
        Run-Checked '编译 Release（包含测试目标）' $cmakeExe @(
            '--build', $buildDir, '--config', 'Release', '--parallel', '4'
        )
        Run-Checked '运行所有 CTest 测试' $ctestExe @(
            '--test-dir', $buildDir, '-C', 'Release', '--output-on-failure'
        )
    } else {
        Run-Checked '快速编译 Release（仅游戏目标，不编译测试）' $cmakeExe @(
            '--build', $buildDir, '--config', 'Release', '--target', 'starport_game', '--parallel', '4'
        )
        Write-Host '默认快速模式：未编译测试目标，也未运行 CTest。需要完整回归时请使用 -RunTests。' -ForegroundColor Yellow
    }

    $exe = Join-Path $buildDir 'Release\starport_game.exe'
    Require-File $exe 'Release 可执行文件'
    if ((Get-Item -LiteralPath $exe).Length -le 0) { throw '游戏 EXE 文件大小为 0，停止发布。' }

    $distDir = Join-Path $projectRoot 'dist'
    if (-not (Test-Path -LiteralPath $distDir)) {
        New-Item -ItemType Directory -Path $distDir -Force | Out-Null
    }
    $lastVersionFile = Join-Path $distDir 'release-version.txt'
    $currentVersion = Get-NextVersion $lastVersionFile (Join-Path $projectRoot 'CMakeLists.txt') $Version
    $releaseName = "Starport_Cleanup_Demo_v$currentVersion"
    $releaseDir = Join-Path $distDir $releaseName
    $zip = Join-Path $distDir ("{0}.zip" -f $releaseName)
    if ((Test-Path -LiteralPath $releaseDir) -or (Test-Path -LiteralPath $zip)) {
        throw ("发布版本已存在：{0}。请使用 -Version 指定新版本号，或修改已有发布包后手动清理。" -f $releaseName)
    }

    New-Item -ItemType Directory -Path $releaseDir | Out-Null
    Copy-Item -LiteralPath $exe -Destination (Join-Path $releaseDir 'starport_game.exe')
    $assetPack = Join-Path $buildDir 'starport.spak'
    Require-File $assetPack 'Starport 共享资源包'
    Copy-Item -LiteralPath $assetPack -Destination (Join-Path $releaseDir 'starport.spak')

    $versionInfo = @"
Game: Starport Cleanup
Version: v$currentVersion
Platform: Windows x64
Build: Release (Visual Studio 2022)
Build Time: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
Tests: $(if ($shouldRunTests) { 'Passed' } else { 'Skipped (fast publish default)' })
"@
    Set-Content -LiteralPath (Join-Path $releaseDir 'VERSION.txt') -Value $versionInfo -Encoding UTF8

    $readme = @"
《星港清剿》试玩版 v$currentVersion

运行：解压整个 ZIP，然后双击 starport_game.exe。
操作：
  Enter：开始/确认
  WASD 或方向键：移动
  Space（空格）：冲击波突围技能（冷却满时释放）
  Shift：朝向冲刺
  F11：全屏
  P：暂停
  Esc：取消/返回
  R：重新开始

玩法：自动 Bolt + Drone；空格手动释放半屏冲击波突围。
      上方显示 HP、XP、SCORE 和 SPACE 技能冷却进度。
      击杀获得 10/30 分，带有分数飘字和轻微短促抖动。
注意：这是 Windows x64 试玩版，无需安装 CMake / Visual Studio。
      默认采用快速发布：只编译游戏，不编译全部测试目标。
      如果提示缺少 VCRUNTIME140.dll / MSVCP140.dll，请安装微软官方
      Visual C++ Redistributable x64：
      https://aka.ms/vs/17/release/vc_redist.x64.exe

请反馈：能否启动、帧率是否稳定、主角动画效果、敌人和升级体验。
"@
    Set-Content -LiteralPath (Join-Path $releaseDir '游戏说明.txt') -Value $readme -Encoding UTF8

    $sha256 = (Get-FileHash -LiteralPath (Join-Path $releaseDir 'starport_game.exe') -Algorithm SHA256).Hash
    Set-Content -LiteralPath (Join-Path $releaseDir 'SHA256.txt') -Value ("starport_game.exe  {0}" -f $sha256) -Encoding ASCII

    Write-Host ("`n== 正在打包：{0} ==" -f $releaseName) -ForegroundColor Cyan
    Compress-Archive -LiteralPath $releaseDir -DestinationPath $zip -CompressionLevel Optimal
    Require-File $zip '最终发布 ZIP'
    if ((Get-Item -LiteralPath $zip).Length -le 0) { throw 'ZIP 文件为空，停止发布。' }

    # Only advance the version after the release archive exists.
    Set-Content -LiteralPath $lastVersionFile -Value $currentVersion -Encoding ASCII

    Write-Host "`n发布成功！" -ForegroundColor Green
    Write-Host ("版本：v{0}" -f $currentVersion)
    Write-Host ("试玩包：{0}" -f $zip) -ForegroundColor Green
    Write-Host '只需要把上面的 ZIP 发给队友，对方解压后启动 starport_game.exe 即可。'
    exit 0
} catch {
    Write-Host ("`n发布失败：{0}" -f $_.Exception.Message) -ForegroundColor Red
    Write-Host '已停止打包；如测试或编译未通过，不会标记为成功版本。' -ForegroundColor Yellow
    exit 1
}
