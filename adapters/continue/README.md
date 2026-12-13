# AI Agents Rogue — Continue

The Continue adapter installs catalog rules as project-local Continue rules without
replacing other Continue configuration:

- Rules → `.continue/rules/aar-*.md`
- MCP servers (optional) → `.continue/mcpServers/aar-rogue-<id>.json` or `.yaml`
- Skills → remain in the catalog under `ai-agents-rogue/skills/`; the generated Rogue
  rule asks Continue to read the matching `SKILL.md` before using it

Run from the project root after cloning the catalog into `ai-agents-rogue/`:

```powershell
pwsh -NoProfile -File .\ai-agents-rogue\scripts\install-continue.ps1 -Target .
```

Windows PowerShell can also be used:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\ai-agents-rogue\scripts\install-continue.ps1 -Target .
```

Wire selected MCP packages:

```powershell
pwsh -NoProfile -File .\ai-agents-rogue\scripts\install-continue.ps1 -Target . -Mcp context7,playwright
```

Use `-Mcp all` for packages with an auto-wire fragment, or omit `-Mcp` / use
`-Mcp none` to install rules only. Each package gets a separate Rogue-owned config file;
other Continue MCP files are left untouched. Files named `aar-rogue-<id>.json` or
`aar-rogue-<id>.yaml` are managed by this installer and updated on rerun. Docs-only packages are not auto-wired.
The installer wires configuration but does not install external runtimes or desktop
applications; see each package README for prerequisites. MCP servers are available in
Continue Agent mode.

The script verifies attribution, official upstream, and GitHub entitlement before
writing files. It only creates or updates files prefixed `aar-` in `.continue/rules/`
and `.continue/mcpServers/`, so unrelated Continue rules and servers are left alone.
Secrets use Continue's `${{ secrets.NAME }}` references; keep values in the local
`.continue/.env` or `.env` file and do not commit them. Re-run after updating the catalog.

The signed shared installer does not yet include Continue in `-Hosts all`; use this
standalone entrypoint until an official signed installer update is available.
