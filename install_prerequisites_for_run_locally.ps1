# Installs Ruby 3.2 and the MSYS2 build tools required by run_locally.ps1.
# Does not build or serve the site, and does not publish to GitHub Pages.
# https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/testing-your-github-pages-site-locally-with-jekyll

$ErrorActionPreference = 'Stop'

function Update-SessionPath {
    $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = "$machine;$user"
}

function Get-RubyVersion {
    if (-not (Get-Command ruby -ErrorAction SilentlyContinue)) {
        return $null
    }
    $raw = & ruby -e "print RUBY_VERSION"
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($raw)) {
        return $null
    }
    return [version]$raw
}

Update-SessionPath

$rubyVersion = Get-RubyVersion
if ($null -eq $rubyVersion -or $rubyVersion -lt [version]'3.2.0') {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
        Write-Error 'Ruby 3.2 or newer is required, and winget is not available to install it.'
    }
    Write-Host 'Installing Ruby 3.2...'
    winget install --id RubyInstallerTeam.Ruby.3.2 -e --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    Update-SessionPath
    $rubyVersion = Get-RubyVersion
    if ($null -eq $rubyVersion) {
        Write-Error 'Ruby was installed but is not on PATH yet. Open a new terminal and run this script again.'
    }
}

$rubyCommand = Get-Command ruby
$rubyRoot = Split-Path (Split-Path $rubyCommand.Source -Parent) -Parent
$gcc = Join-Path $rubyRoot 'msys64\ucrt64\bin\gcc.exe'
if (-not (Test-Path $gcc)) {
    if (-not (Get-Command ridk -ErrorAction SilentlyContinue)) {
        Write-Error 'Ruby is installed, but ridk was not found. Install Ruby with RubyInstaller, then run this script again.'
    }
    Write-Host 'Installing MSYS2 and the MinGW build tools...'
    & ridk install 1 3
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

Write-Host 'Prerequisites are ready. Run .\run_locally.ps1 to preview the site.'
