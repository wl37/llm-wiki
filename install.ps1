#Requires -Version 5.1
# install.ps1 — Install or update the llm-wiki Claude skill
# Usage: irm https://raw.githubusercontent.com/wl37/llm-wiki/main/install.ps1 | iex
# If blocked by execution policy, run first:
#   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
$ErrorActionPreference = "Stop"

$SkillName = "llm-wiki"
$RepoUrl = "https://github.com/wl37/llm-wiki/archive/refs/heads/main.zip"
$SkillsDir = Join-Path $env:APPDATA "Claude\user_skills"
$InstallDir = Join-Path $SkillsDir $SkillName

Write-Host "llm-wiki Claude Skill Installer"
Write-Host "================================"

# Create skills directory if it doesn't exist
if (-not (Test-Path $SkillsDir)) {
    Write-Host "Creating skills directory: $SkillsDir"
    New-Item -ItemType Directory -Path $SkillsDir -Force | Out-Null
}

# Handle existing installation
if (Test-Path $InstallDir) {
    Write-Host "Updating existing installation at: $InstallDir"
    Remove-Item -Recurse -Force $InstallDir
} else {
    Write-Host "Installing to: $InstallDir"
}

# Download and extract
$TmpZip = Join-Path $env:TEMP "llm-wiki.zip"
$TmpDir = Join-Path $env:TEMP "llm-wiki-extract"

Write-Host "Downloading..."
Invoke-WebRequest -Uri $RepoUrl -OutFile $TmpZip -UseBasicParsing

Write-Host "Extracting..."
if (Test-Path $TmpDir) { Remove-Item -Recurse -Force $TmpDir }
Expand-Archive -Path $TmpZip -DestinationPath $TmpDir -Force

# GitHub extracts to llm-wiki-main/; the skill lives in the llm-wiki/ subfolder
$ExtractedDir = Join-Path $TmpDir "llm-wiki-main\llm-wiki"
Move-Item -Path $ExtractedDir -Destination $InstallDir

# Cleanup
Remove-Item $TmpZip -Force
Remove-Item $TmpDir -Recurse -Force

Write-Host ""
Write-Host "Done! llm-wiki installed to:"
Write-Host "  $InstallDir"
Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Restart the Claude desktop app"
Write-Host "  2. Enable your local MCP tool (Desktop Commander or Filesystem)"
Write-Host "  3. Say 'wiki init C:\path\to\wiki `"Topic Name`"' to create your first wiki"
