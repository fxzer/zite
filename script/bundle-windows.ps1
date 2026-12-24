[CmdletBinding()]
Param(
    [Parameter()][Alias('i')][switch]$Install,
    [Parameter()][Alias('h')][switch]$Help,
    [Parameter()][Alias('a')][string]$Architecture
)

# https://stackoverflow.com/questions/57949031/powershell-script-stops-if-program-fails-like-bash-set-o-errexit
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$buildSuccess = $false

$OSArchitecture = switch ([System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture) {
    "X64" { "x86_64" }
    "Arm64" { "aarch64" }
    default { throw "Unsupported architecture" }
}

$Architecture = if ($Architecture) {
    $Architecture
} else {
    $OSArchitecture
}

$CargoOutDir = "./target/$Architecture-pc-windows-msvc/release"

function Get-VSArch {
    param(
        [string]$Arch
    )

    switch ($Arch) {
        "x86_64" { "amd64" }
        "aarch64" { "arm64" }
    }
}

$target = "$Architecture-pc-windows-msvc"

if ($Help) {
    Write-Output "Usage: bundle-windows.ps1 [-Architecture x86_64|aarch64] [-Install] [-Help]"
    Write-Output "Build the installer for Windows."
    Write-Output "Options:"
    Write-Output "  -Architecture, -a Which architecture to build (x86_64 or aarch64)"
    Write-Output "  -Install, -i      Run the installer after building."
    Write-Output "  -Help, -h         Show this help message."
    exit 0
}

$vsDevShell = Get-ChildItem -Path "C:\Program Files\Microsoft Visual Studio\2022\*\Common7\Tools\Launch-VsDevShell.ps1" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($vsDevShell) {
    Push-Location
    & $vsDevShell.FullName -Arch (Get-VSArch -Arch $Architecture) -HostArch (Get-VSArch -Arch $OSArchitecture)
    Pop-Location
}

$workspace = (Resolve-Path "$PSScriptRoot\..").Path
$env:ZED_WORKSPACE = $workspace

Push-Location -Path "$workspace\crates\zite"
$channel = Get-Content "RELEASE_CHANNEL"
$env:ZED_RELEASE_CHANNEL = $channel
$env:RELEASE_CHANNEL = $channel
Pop-Location

<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
if ([string]::IsNullOrWhiteSpace($env:RELEASE_VERSION)) {
    $cargoToml = Get-Content "$workspace\crates\zite\Cargo.toml"
    $env:RELEASE_VERSION = ($cargoToml | Select-String -Pattern '^version = "(.*)"' | Select-Object -First 1).Matches.Groups[1].Value
=======
$appExeName = "Zed"
$appSetupName = "Zed-$Architecture"
switch ($channel) {
    "stable" {
        $appId = "{{2DB0DA96-CA55-49BB-AF4F-64AF36A86712}"
        $appIconName = "app-icon"
        $appName = "Zed"
        $appMutex = "Zed-Stable-Instance-Mutex"
        $regValueName = "Zed"
        $appUserId = "ZedIndustries.Zed"
        $appShellNameShort = "&Zed"
        $explorerCommandClsid = "6a1f6b13-3b82-48a1-9e06-7bb0a6d0bffd"
    }
    "preview" {
        $appId = "{{F70E4811-D0E2-4D88-AC99-D63752799F95}"
        $appIconName = "app-icon-preview"
        $appName = "Zed Preview"
        $appMutex = "Zed-Preview-Instance-Mutex"
        $regValueName = "ZedPreview"
        $appUserId = "ZedIndustries.Zed.Preview"
        $appShellNameShort = "&Zed Preview"
        $explorerCommandClsid = "af8e85ea-fb20-4db2-93cf-56513c1ec697"
    }
    "nightly" {
        $appId = "{{1BDB21D3-14E7-433C-843C-9C97382B2FE0}"
        $appIconName = "app-icon-nightly"
        $appName = "Zed Nightly"
        $appMutex = "Zed-Nightly-Instance-Mutex"
        $regValueName = "ZedNightly"
        $appUserId = "ZedIndustries.Zed.Nightly"
        $appShellNameShort = "&Zed Nightly"
        $explorerCommandClsid = "266f2cfe-1653-42af-b55c-fe3590c83871"
    }
    "dev" {
        $appId = "{{8357632E-24A4-4F32-BA97-E575B4D1FE5D}"
        $appIconName = "app-icon-dev"
        $appName = "Zed Dev"
        $appMutex = "Zed-Dev-Instance-Mutex"
        $regValueName = "ZedDev"
        $appUserId = "ZedIndustries.Zed.Dev"
        $appShellNameShort = "&Zed Dev"
        $explorerCommandClsid = $null
    }
    default { throw "Can't bundle installer for $channel." }
}

function CheckEnvironmentVariables {
    if(-not $env:CI) {
        return
    }

    $requiredVars = @('ZED_WORKSPACE', 'RELEASE_VERSION', 'ZED_RELEASE_CHANNEL')

    foreach ($var in $requiredVars) {
        if ([string]::IsNullOrWhiteSpace([Environment]::GetEnvironmentVariable($var))) {
            Write-Error "$var is not set"
            exit 1
        }
    }

    # On PRs from forks the signing secrets are not populated,
    # so skip code signing instead of failing, like bundle-mac does.
    $signingVars = @(
        'AZURE_TENANT_ID', 'AZURE_CLIENT_ID', 'AZURE_CLIENT_SECRET',
        'ACCOUNT_NAME', 'CERT_PROFILE_NAME', 'ENDPOINT',
        'FILE_DIGEST', 'TIMESTAMP_DIGEST', 'TIMESTAMP_SERVER'
    )

    $missingVars = @($signingVars | Where-Object { [string]::IsNullOrWhiteSpace([Environment]::GetEnvironmentVariable($_)) })
    if ($missingVars.Count -eq 0) {
        $script:canCodeSign = $true
    } else {
        Write-Host "====== WARNING ======"
        Write-Host "One or more of the following variables are missing: $($missingVars -join ', ')"
        Write-Host "This bundle will not be code signed"
        Write-Host "====== WARNING ======"
    }
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
}

$innoDir = "$workspace\inno\$Architecture"

function PrepareForBundle {
    if (Test-Path "$innoDir") {
        Remove-Item -Path "$innoDir" -Recurse -Force
    }
    New-Item -Path "$innoDir" -ItemType Directory -Force
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
    Copy-Item -Path "$workspace\crates\zite\resources\windows\*" -Destination "$innoDir" -Recurse -Force
    New-Item -Path "$innoDir\make_appx" -ItemType Directory -Force
    New-Item -Path "$innoDir\appx" -ItemType Directory -Force
=======
    Copy-Item -Path "$env:ZED_WORKSPACE\crates\zed\resources\windows\*" -Destination "$innoDir" -Recurse -Force
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
    New-Item -Path "$innoDir\bin" -ItemType Directory -Force
    New-Item -Path "$innoDir\tools" -ItemType Directory -Force

    rustup target add $target
}

function GenerateLicenses {
    . $PSScriptRoot/generate-licenses.ps1
}

<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
function BuildZiteAndItsFriends {
    Write-Output "Building Zite and its friends, for channel: $channel"
    cargo build --release --package zite --package cli --package auto_update_helper --target $target
    Copy-Item -Path ".\$CargoOutDir\zite.exe" -Destination "$innoDir\Zite.exe" -Force
    Copy-Item -Path ".\$CargoOutDir\cli.exe" -Destination "$innoDir\cli.exe" -Force
    Copy-Item -Path ".\$CargoOutDir\auto_update_helper.exe" -Destination "$innoDir\auto_update_helper.exe" -Force
    switch ($channel) {
        "stable" {
            cargo build --release --features stable --no-default-features --package explorer_command_injector --target $target
        }
        default {
            cargo build --release --package explorer_command_injector --target $target
        }
    }
    Copy-Item -Path ".\$CargoOutDir\explorer_command_injector.dll" -Destination "$innoDir\zed_explorer_command_injector.dll" -Force
=======
function BuildZedAndItsFriends {
    Write-Output "Building Zed and its friends, for channel: $channel"
    # Build zed.exe, cli.exe and auto-update-helper.exe
    cargo --config .cargo/bundle-config.toml build --release --package zed --package cli --package auto_update_helper --target $target
    Copy-Item -Path ".\$CargoOutDir\zed.exe" -Destination "$innoDir\Zed.exe" -Force
    Copy-Item -Path ".\$CargoOutDir\cli.exe" -Destination "$innoDir\cli.exe" -Force
    Copy-Item -Path ".\$CargoOutDir\auto-update-helper.exe" -Destination "$innoDir\auto_update_helper.exe" -Force
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
}

function BuildRemoteServer {
    Write-Output "Building remote_server for $target"
    cargo build --release --package remote_server --target $target

<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
    $remoteServerSrc = (Resolve-Path ".\$CargoOutDir\remote_server.exe").Path
    $remoteServerDst = "$workspace\target\zite-remote-server-windows-$Architecture.gz"
    Write-Output "Compressing remote_server to $remoteServerDst"

    $input = [System.IO.File]::OpenRead($remoteServerSrc)
    $output = [System.IO.File]::Create($remoteServerDst)
    $gzip = New-Object System.IO.Compression.GZipStream($output, [System.IO.Compression.CompressionLevel]::Optimal)
    try {
        $input.CopyTo($gzip)
    } finally {
        $gzip.Dispose()
        $output.Dispose()
        $input.Dispose()
=======
    # SSH clients expect remote_server.exe inside the archive.
    Copy-Item -Path ".\$CargoOutDir\remote-server.exe" -Destination "$innoDir\remote_server.exe" -Force
    $remoteServerSrc = (Resolve-Path "$innoDir\remote_server.exe").Path

    if ($canCodeSign) {
        Write-Output "Code signing remote_server.exe"
        & "$innoDir\sign.ps1" $remoteServerSrc
    }

    $remoteServerDst = "$env:ZED_WORKSPACE\target\zed-remote-server-windows-$Architecture.zip"
    Write-Output "Compressing remote_server to $remoteServerDst"
    Compress-Archive -Path $remoteServerSrc -DestinationPath $remoteServerDst -Force
    Remove-Item -Path $remoteServerSrc -Force

    Write-Output "Remote server compressed successfully"
}

function ZipZedAndItsFriendsDebug {
    $items = @(
        ".\$CargoOutDir\zed.pdb",
        ".\$CargoOutDir\cli.pdb",
        ".\$CargoOutDir\auto_update_helper.pdb",
        ".\$CargoOutDir\remote_server.pdb"
    )
    if ($explorerCommandClsid) {
        $items += ".\$CargoOutDir\explorer_command.pdb"
    }

    Compress-Archive -Path $items -DestinationPath ".\$CargoOutDir\zed-$env:RELEASE_VERSION-$env:ZED_RELEASE_CHANNEL.dbg.zip" -Force
}


function UploadToSentry {
    if (-not (Get-Command "sentry-cli" -ErrorAction SilentlyContinue)) {
        Write-Output "sentry-cli not found. skipping sentry upload."
        Write-Output "install with: 'winget install -e --id=Sentry.sentry-cli'"
        return
    }
    if ([string]::IsNullOrWhiteSpace($env:SENTRY_AUTH_TOKEN)) {
        Write-Output "missing SENTRY_AUTH_TOKEN. skipping sentry upload."
        return
    }
    Write-Output "Uploading zed debug symbols to sentry..."
    for ($i = 1; $i -le 3; $i++) {
        try {
            sentry-cli debug-files upload --include-sources --wait -p zed -o zed-dev $CargoOutDir
            break
        }
        catch {
            Write-Output "Sentry upload attempt $i failed: $_"
            if ($i -eq 3) {
                Write-Output "All sentry upload attempts failed"
                throw
            }
            Start-Sleep -Seconds 2
        }
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
    }
}

function MakeAppx {
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
    $manifestFile = "$workspace\crates\explorer_command_injector\AppxManifest.xml"
    Copy-Item -Path "$manifestFile" -Destination "$innoDir\make_appx\AppxManifest.xml"
    $makeAppx = Get-ChildItem -Path "C:\Program Files (x86)\Windows Kits\10\bin\10.*\x64\makeappx.exe" -ErrorAction SilentlyContinue | Sort-Object FullName -Descending | Select-Object -First 1
    if (-not $makeAppx) {
        throw "makeappx.exe not found; install the Windows 10/11 SDK"
    }
    & $makeAppx.FullName pack /d "$innoDir\make_appx" /p "$innoDir\zed_explorer_command_injector.appx" /nv
}

function DownloadAMDGpuServices {
    # If you update the AGS SDK version, please also update the version in `crates/gpui/src/platform/windows/directx_renderer.rs`
    $url = "https://codeload.github.com/GPUOpen-LibrariesAndSDKs/AGS_SDK/zip/refs/tags/v6.3.0"
    $zipPath = ".\AGS_SDK_v6.3.0.zip"
    Invoke-WebRequest -Uri $url -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath "." -Force
}

=======
    New-Item -Path "$innoDir\make_appx" -ItemType Directory -Force
    New-Item -Path "$innoDir\appx" -ItemType Directory -Force
    Copy-Item -Path "$env:ZED_WORKSPACE\crates\zed\resources\$appIconName.png" -Destination "$innoDir\appx\Logo.png"

    $values = @{
        PackageName = $appUserId
        ApplicationId = $regValueName
        DisplayName = $appName
        ExplorerCommandClsid = $explorerCommandClsid
    }
    $manifest = Get-Content -Raw -LiteralPath "$innoDir\AppxManifest.xml.in"
    foreach ($key in $values.Keys) {
        $manifest = $manifest.Replace("@$key@", $values[$key])
    }
    Set-Content -LiteralPath "$innoDir\make_appx\AppxManifest.xml" -Value $manifest -Encoding utf8

    # Sparse package files resolve against the external install directory, not the archive.
    $sdk = "C:\Program Files (x86)\Windows Kits\10\bin\10.0.26100.0\x64"
    & "$sdk\makeappx.exe" pack /d "$innoDir\make_appx" /p "$innoDir\appx\Zed.appx" /nv
}

function SignZedAndItsFriends {
    if (-not $canCodeSign) {
        return
    }

    $files = "$innoDir\Zed.exe,$innoDir\cli.exe,$innoDir\auto_update_helper.exe"
    if ($explorerCommandClsid) {
        $files += ",$innoDir\appx\explorer_command.dll,$innoDir\appx\Zed.appx"
    }
    & "$innoDir\sign.ps1" $files
}

>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
function DownloadConpty {
    $url = "https://github.com/microsoft/terminal/releases/download/v1.25.3131.0/Microsoft.Windows.Console.ConPTY.1.25.261109001.nupkg"
    $zipPath = ".\Microsoft.Windows.Console.ConPTY.1.25.261109001.nupkg"
    Invoke-WebRequest -Uri $url -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath ".\conpty" -Force
}

function CollectFiles {
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
    Move-Item -Path "$innoDir\zed_explorer_command_injector.appx" -Destination "$innoDir\appx\zed_explorer_command_injector.appx" -Force
    Move-Item -Path "$innoDir\zed_explorer_command_injector.dll" -Destination "$innoDir\appx\zed_explorer_command_injector.dll" -Force
    Move-Item -Path "$innoDir\cli.exe" -Destination "$innoDir\bin\zite.exe" -Force
    Move-Item -Path "$innoDir\zed.sh" -Destination "$innoDir\bin\zite" -Force
=======
    Move-Item -Path "$innoDir\cli.exe" -Destination "$innoDir\bin\zed.exe" -Force
    Move-Item -Path "$innoDir\zed.sh" -Destination "$innoDir\bin\zed" -Force
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
    Move-Item -Path "$innoDir\auto_update_helper.exe" -Destination "$innoDir\tools\auto_update_helper.exe" -Force
    if($Architecture -eq "aarch64") {
        New-Item -Type Directory -Path "$innoDir\arm64" -Force
        Move-Item -Path ".\conpty\build\native\runtimes\arm64\OpenConsole.exe" -Destination "$innoDir\arm64\OpenConsole.exe" -Force
        Move-Item -Path ".\conpty\runtimes\win-arm64\native\conpty.dll" -Destination "$innoDir\conpty.dll" -Force
    }
    else {
        New-Item -Type Directory -Path "$innoDir\x64" -Force
        New-Item -Type Directory -Path "$innoDir\arm64" -Force
        Move-Item -Path ".\conpty\build\native\runtimes\x64\OpenConsole.exe" -Destination "$innoDir\x64\OpenConsole.exe" -Force
        Move-Item -Path ".\conpty\build\native\runtimes\arm64\OpenConsole.exe" -Destination "$innoDir\arm64\OpenConsole.exe" -Force
        Move-Item -Path ".\conpty\runtimes\win-x64\native\conpty.dll" -Destination "$innoDir\conpty.dll" -Force
    }
}

function BuildInstaller {
    $issFilePath = "$innoDir\zed.iss"
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
    switch ($channel) {
        "stable" {
            $appId = "{{2DB0DA96-CA55-49BB-AF4F-64AF36A86712}"
            $appIconName = "app-icon"
            $appName = "Zite"
            $appDisplayName = "Zite"
            $appSetupName = "Zite-$Architecture"
            # Must match `app_identifier()` in crates/release_channel/src/lib.rs plus the "-Instance-Mutex" suffix
            # used by crates/zite/src/zite/windows_only_instance.rs.
            $appMutex = "Zite-Editor-Stable-Instance-Mutex"
            $appExeName = "Zite"
            $regValueName = "Zite"
            $appUserId = "Farshed.Zite"
            $appShellNameShort = "W&u"
            $appAppxFullName = "Farshed.Zite_1.0.0.0_neutral__japxn1gcva8rg"
        }
        "dev" {
            $appId = "{{8357632E-24A4-4F32-BA97-E575B4D1FE5D}"
            $appIconName = "app-icon-dev"
            $appName = "Zite Dev"
            $appDisplayName = "Zite Dev"
            $appSetupName = "Zite-$Architecture"
            $appMutex = "Zite-Editor-Dev-Instance-Mutex"
            $appExeName = "Zite"
            $regValueName = "ZiteDev"
            $appUserId = "Farshed.Zite.Dev"
            $appShellNameShort = "W&u Dev"
            $appAppxFullName = "Farshed.Zite_1.0.0.0_neutral__japxn1gcva8rg"
        }
        default {
            Write-Error "can't bundle installer for $channel."
            exit 1
        }
    }
=======
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0

    # Windows runner 2022 default has iscc in PATH, https://github.com/actions/runner-images/blob/main/images/windows/Windows2022-Readme.md
    $innoSetupPath = "C:\Program Files (x86)\Inno Setup 6\ISCC.exe"

    $definitions = @{
        "AppId"          = $appId
        "AppIconName"    = $appIconName
        "OutputDir"      = "$workspace\target"
        "AppSetupName"   = $appSetupName
        "AppName"        = $appName
        "AppDisplayName" = $appName
        "RegValueName"   = $regValueName
        "AppMutex"       = $appMutex
        "AppExeName"     = $appExeName
        "ResourcesDir"   = "$innoDir"
        "ShellNameShort" = $appShellNameShort
        "AppUserId"      = $appUserId
        "Version"        = "$env:RELEASE_VERSION"
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
        "SourceDir"      = "$workspace"
        "AppxFullName"   = $appAppxFullName
=======
        "SourceDir"      = "$env:ZED_WORKSPACE"
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
    }

    $defs = @()
    if ($explorerCommandClsid) {
        $defs += "/dWithExplorerExtension"
    }
    foreach ($key in $definitions.Keys) {
        $defs += "/d$key=`"$($definitions[$key])`""
    }

    $innoArgs = @($issFilePath) + $defs

    Write-Host "Running Inno Setup: $innoSetupPath $innoArgs"
    $process = Start-Process -FilePath $innoSetupPath -ArgumentList $innoArgs -NoNewWindow -Wait -PassThru

    if ($process.ExitCode -eq 0) {
        Write-Host "Inno Setup successfully compiled the installer"
        if ($env:GITHUB_ENV) {
            Write-Output "SETUP_PATH=target/$appSetupName.exe" >> $env:GITHUB_ENV
        }
        $script:buildSuccess = $true
    }
    else {
        Write-Host "Inno Setup failed: $($process.ExitCode)"
        $script:buildSuccess = $false
    }
}

Push-Location $workspace
PrepareForBundle
GenerateLicenses
BuildZiteAndItsFriends
BuildRemoteServer
<<<<<<< 97ba257be1dfbdfce8e620051936d893204597b1
MakeAppx
DownloadAMDGpuServices
=======
if ($explorerCommandClsid) {
    cargo --config .cargo/bundle-config.toml build --release --features $channel --no-default-features --package explorer_command --target $target
    MakeAppx
    Copy-Item -Path ".\$CargoOutDir\explorer_command.dll" -Destination "$innoDir\appx\explorer_command.dll" -Force
}
SignZedAndItsFriends
ZipZedAndItsFriendsDebug
>>>>>>> eb6ddec19d27e4eebe7dec6dc73159e04066b9d0
DownloadConpty
CollectFiles
BuildInstaller
Pop-Location

if ($buildSuccess) {
    Write-Output "Build successful"
    if ($Install) {
        Write-Output "Installing Zite..."
        Start-Process -FilePath "$workspace/target/Zite-$Architecture.exe"
    }
    exit 0
}
else {
    Write-Output "Build failed"
    exit 1
}
