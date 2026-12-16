# Local preview only. This does not publish to GitHub Pages.
# First-time setup: .\install_prerequisites_for_run_locally.ps1
# https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/testing-your-github-pages-site-locally-with-jekyll

Set-Location $PSScriptRoot
$ErrorActionPreference = 'Stop'

try {
    bundle install
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    # Build into _site and serve on this machine only. Rebuilds when files change.
    # --open-url opens the site once Jekyll is ready.
    bundle exec jekyll serve --host 127.0.0.1 --port 4000 --open-url --livereload
} finally {
    cmd /c pause
}
