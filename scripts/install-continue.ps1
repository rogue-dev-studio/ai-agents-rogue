<#
.SYNOPSIS
  Install AI Agents Rogue rules and optional MCP servers for Continue.
.PARAMETER Target
  Project root containing the ai-agents-rogue catalog (default: current directory).
.PARAMETER Mcp
  Optional MCP package ids: none (default), one id, comma-list, or all ready packages.
#>
param(
  [string]$Target = ".",
  [string[]]$Mcp = @("none")
)

# ATTRIBUTION: Rogue Development | https://github.com/rogue-dev-studio | DO-NOT-REMOVE

$ErrorActionPreference = "Stop"

$CatalogRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$TargetRoot = (Resolve-Path $Target).Path

function Assert-Gate([string]$ScriptName) {
  $gate = Join-Path $PSScriptRoot $ScriptName
  if (-not (Test-Path -LiteralPath $gate)) {
    throw "Required gate script is missing: $gate"
  }
  & $gate -CatalogRoot $CatalogRoot
  if ($LASTEXITCODE -ne 0) {
    throw "Required gate failed: $ScriptName"
  }
}

function Get-CatalogRelativePath {
  $target = $TargetRoot.TrimEnd('\', '/')
  $catalog = $CatalogRoot.TrimEnd('\', '/')
  if ([string]::Equals($target, $catalog, [System.StringComparison]::OrdinalIgnoreCase)) {
    return "."
  }
  $targetUri = New-Object System.Uri (($target -replace '\\', '/') + '/')
  $catalogUri = New-Object System.Uri (($catalog -replace '\\', '/') + '/')
  $relative = [Uri]::UnescapeDataString($targetUri.MakeRelativeUri($catalogUri).ToString()).TrimEnd('/')
  if ($relative -eq ".") { return "." }
  if (-not $relative -or $relative -match '^\.\.(/|$)') {
    throw "The catalog must be inside the target project so Continue rules work on other machines."
  }
  return $relative.Replace('/', '\')
}

function Get-McpPackageIds([string[]]$Spec) {
  $parts = @()
  foreach ($entry in $Spec) {
    if ([string]::IsNullOrWhiteSpace($entry)) { continue }
    $parts += @($entry.Split(",") | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ })
  }
  if ($parts.Count -eq 0 -or ($parts.Count -eq 1 -and $parts[0] -eq "none")) { return @() }
  if ($parts -contains "none") { throw "'none' cannot be combined with MCP package ids." }

  $mcpRoot = Join-Path $CatalogRoot "mcp"
  $ids = @()
  if ($parts -contains "all") {
    $ids += Get-ChildItem $mcpRoot -Directory |
      Where-Object { $_.Name -notlike "_*" -and (Test-Path (Join-Path $_.FullName "cursor.mcp.fragment.json")) } |
      ForEach-Object { $_.Name }
  }
  foreach ($id in $parts) {
    if ($id -eq "all") { continue }
    if ($id -notmatch '^[a-z0-9][a-z0-9-]*$') { throw "Invalid MCP package id: $id" }
    $packageDir = Join-Path $mcpRoot $id
    if (-not (Test-Path -LiteralPath $packageDir -PathType Container)) {
      throw "Unknown MCP package: $id (expected mcp/$id)"
    }
    $ids += $id
  }

  foreach ($id in @($ids | Select-Object -Unique)) {
    $packageDir = Join-Path $mcpRoot $id
    if (-not (Test-Path (Join-Path $packageDir "cursor.mcp.fragment.json"))) {
      throw "MCP package '$id' has no auto-wire fragment; see mcp/$id/README.md"
    }
  }
  return @($ids | Select-Object -Unique)
}

function Get-ContinueMcpConfig([string]$Id) {
  $packageDir = Join-Path (Join-Path $CatalogRoot "mcp") $Id
  $fragmentPath = Join-Path $packageDir "cursor.mcp.fragment.json"
  $nodeFragment = Join-Path $packageDir "cursor.mcp.fragment.node.json"
  if (-not (Get-Command uvx -ErrorAction SilentlyContinue) -and (Test-Path $nodeFragment)) {
    $fragmentPath = $nodeFragment
  }

  $raw = Get-Content -LiteralPath $fragmentPath -Raw -Encoding UTF8
  $catalogToken = $CatalogRoot -replace '\\', '/'
  $workspaceToken = $TargetRoot -replace '\\', '/'
  $raw = $raw.Replace('${AAR_CATALOG}', $catalogToken)
  $raw = $raw.Replace('${workspaceFolder}/ai-agents-rogue', $catalogToken)
  $raw = $raw.Replace('${workspaceFolder}', $workspaceToken)
  $raw = [regex]::Replace($raw, '\$\{env:([A-Za-z_][A-Za-z0-9_]*)\}', [System.Text.RegularExpressions.MatchEvaluator]{
    param($match)
    return '${{ secrets.' + $match.Groups[1].Value + ' }}'
  })

  try {
    $fragment = $raw | ConvertFrom-Json
  } catch {
    throw "Invalid MCP fragment JSON for '$Id': $fragmentPath"
  }

  if (-not $fragment.mcpServers) {
    if (-not $fragment.name -or -not $fragment.command) {
      throw "MCP fragment '$Id' must define mcpServers or a named command."
    }
    $serverName = [string]$fragment.name
    $serverConfig = [ordered]@{}
    foreach ($property in $fragment.PSObject.Properties) {
      if ($property.Name -ne "name") { $serverConfig[$property.Name] = $property.Value }
    }
    $servers = [ordered]@{}
    $servers[$serverName] = [pscustomobject]$serverConfig
    $fragment = [pscustomobject]@{ mcpServers = [pscustomobject]$servers }
  }

  $serverProperties = @($fragment.mcpServers.PSObject.Properties)
  if ($serverProperties.Count -eq 0) {
    throw "MCP fragment '$Id' contains no servers."
  }
  foreach ($property in $serverProperties) {
    $server = $property.Value
    if ($server.url -and -not $server.type) {
      $transport = if ([string]$server.url -match '/sse/?$') { "sse" } else { "streamable-http" }
      $server | Add-Member -NotePropertyName type -NotePropertyValue $transport
    }
    if ($Id -eq "linkedin" -and -not $server.cwd) {
      $server | Add-Member -NotePropertyName cwd -NotePropertyValue $CatalogRoot
    }
  }
  return $fragment
}

function ConvertTo-YamlScalar([object]$Value) {
  if ($null -eq $Value) { return "null" }
  $json = ConvertTo-Json -InputObject $Value -Compress -Depth 20
  if ($json -is [array]) { return ($json -join "") }
  return [string]$json
}

function ConvertTo-ContinueMcpYaml([string]$Id, $Servers) {
  $lines = New-Object System.Collections.Generic.List[string]
  [void]$lines.Add("name: `"AI Agents Rogue - $Id`"")
  [void]$lines.Add("version: 0.0.1")
  [void]$lines.Add("schema: v1")
  [void]$lines.Add("mcpServers:")

  foreach ($property in @($Servers.PSObject.Properties)) {
    [void]$lines.Add("  - name: $(ConvertTo-YamlScalar $property.Name)")
    foreach ($serverProperty in @($property.Value.PSObject.Properties)) {
      $name = $serverProperty.Name
      $value = $serverProperty.Value
      if ($null -eq $value) {
        [void]$lines.Add("    ${name}: null")
      } elseif ($value -is [string] -or $value -is [ValueType]) {
        [void]$lines.Add("    ${name}: $(ConvertTo-YamlScalar $value)")
      } elseif ($value -is [System.Collections.IDictionary]) {
        [void]$lines.Add("    ${name}:")
        foreach ($entry in $value.GetEnumerator()) {
          [void]$lines.Add("      $($entry.Key): $(ConvertTo-YamlScalar $entry.Value)")
        }
      } elseif ($value -is [System.Collections.IEnumerable]) {
        [void]$lines.Add("    ${name}:")
        foreach ($item in $value) {
          [void]$lines.Add("      - $(ConvertTo-YamlScalar $item)")
        }
      } else {
        [void]$lines.Add("    ${name}:")
        foreach ($nested in @($value.PSObject.Properties)) {
          [void]$lines.Add("      $($nested.Name): $(ConvertTo-YamlScalar $nested.Value)")
        }
      }
    }
  }
  return ($lines -join "`n") + "`n"
}

function Install-ContinueMcp($Configs) {
  if ($Configs.Count -eq 0) {
    Write-Host "Continue MCP: none requested"
    return
  }

  $destination = Join-Path $TargetRoot ".continue\mcpServers"
  New-Item -ItemType Directory -Path $destination -Force | Out-Null
  foreach ($config in $Configs) {
    $hasRemoteServer = @($config.Value.mcpServers.PSObject.Properties | Where-Object { $_.Value.url }).Count -gt 0
    if ($hasRemoteServer) {
      $path = Join-Path $destination "aar-rogue-$($config.Id).yaml"
      $yaml = ConvertTo-ContinueMcpYaml $config.Id $config.Value.mcpServers
      [System.IO.File]::WriteAllText($path, $yaml)
      $legacyPath = Join-Path $destination "aar-rogue-$($config.Id).json"
      if (Test-Path -LiteralPath $legacyPath) {
        Remove-Item -LiteralPath $legacyPath -Force
      }
    } else {
      $path = Join-Path $destination "aar-rogue-$($config.Id).json"
      $json = $config.Value | ConvertTo-Json -Depth 20
      [System.IO.File]::WriteAllText($path, $json + "`n")
    }
    Write-Host "Continue MCP wired: $($config.Id) -> $(Split-Path $path -Leaf)"
  }
}

Assert-Gate "verify-attribution.ps1"
Assert-Gate "verify-official-upstream.ps1"
Assert-Gate "check-github-entitlement.ps1"

$mcpConfigs = @()
foreach ($id in @(Get-McpPackageIds $Mcp)) {
  $mcpConfigs += [pscustomobject]@{
    Id = $id
    Value = Get-ContinueMcpConfig $id
  }
}

$rulesSource = Join-Path $CatalogRoot "rules"
if (-not (Test-Path -LiteralPath $rulesSource)) {
  throw "Rules directory is missing: $rulesSource"
}

$catalogRelativePath = (Get-CatalogRelativePath) -replace '\\', '/'
$destination = Join-Path $TargetRoot ".continue\rules"
New-Item -ItemType Directory -Path $destination -Force | Out-Null

$alwaysApplyRules = @("author", "global", "security")
Get-ChildItem $rulesSource -File -Filter "*.md" | ForEach-Object {
  $name = [System.IO.Path]::GetFileNameWithoutExtension($_.Name)
  $alwaysApply = if ($alwaysApplyRules -contains $name) { "true" } else { "false" }
  $description = "AI Agents Rogue $name guidance. Apply when relevant to the task."
  $body = Get-Content $_.FullName -Raw -Encoding UTF8
  $content = @"
---
name: AI Agents Rogue - $name
description: $description
alwaysApply: $alwaysApply
---

$body
"@
  Set-Content -Path (Join-Path $destination "aar-$name.md") -Value $content -Encoding UTF8
}

$rule = @"
---
name: AI Agents Rogue
description: Project workflow, attribution, and skill-loading guidance for AI Agents Rogue.
alwaysApply: true
---

# AI Agents Rogue

Follow the project root ``AGENTS.md`` when present; otherwise read
``$catalogRelativePath/AGENTS.md``. Follow applicable rules in ``.continue/rules/aar-*.md``.
If the project root has ``TEAM.md``, follow its active-team scope.
Before substantial work, read ``WORKMODE.md`` and ``LANGMODE.md`` if present, plus
``$catalogRelativePath/WORKMODES.md`` and ``$catalogRelativePath/LANGMODES.md``.
For a task that matches a catalog skill, read its ``SKILL.md`` from
``$catalogRelativePath/skills/<skill-name>/SKILL.md`` before acting. For nested skills,
use their actual path under ``$catalogRelativePath/skills/``.

Before using catalog content, run the attribution, official-upstream, and entitlement
checks in ``$catalogRelativePath/scripts/``. Stop if any check fails.
"@
Set-Content -Path (Join-Path $destination "aar-ai-agents-rogue.md") -Value $rule -Encoding UTF8

Write-Host "Continue rules installed in: $destination"
$skillsPath = [System.IO.Path]::GetFullPath((Join-Path $TargetRoot ($catalogRelativePath.Replace('/', '\') + '\skills')))
Write-Host "Catalog skills remain available at: $skillsPath"
Install-ContinueMcp $mcpConfigs
