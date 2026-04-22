# rf-mcp Setup Guide
> Robot Framework MCP Server — from zero to running in VS Code with Cline

---

## Prerequisites

Before installing, make sure you have the following:

- **Python 3.10+**
- **Robot Framework 7.0+**
- **FastMCP 2.8+** (compatible with both 2.x and 3.x)
- **uv** package manager ([astral.sh/uv](https://astral.sh/uv))
- **VS Code** with the **Cline** extension (`saoudrizwan.claude-dev`)

> `rf-mcp` comes with minimal dependencies by default. To use specific libraries (Browser, Selenium, Appium, etc.), install the corresponding extras or libraries separately.

---

## Step 1 — Install uv

Open PowerShell and run:

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

Close and reopen PowerShell after installation so the PATH updates. Verify:

```powershell
uv --version
```

---

## Step 2 — Create your project

```powershell
mkdir use-rfcmp
cd use-rfcmp
uv init
```

---

## Step 3 — Install rf-mcp

Choose the bundle that matches your needs:

```powershell
# Minimal install
uv add rf-mcp

# Feature bundles — install what you need
uv pip install rf-mcp[web]       # Browser Library + SeleniumLibrary
uv pip install rf-mcp[mobile]    # AppiumLibrary
uv pip install rf-mcp[api]       # RequestsLibrary
uv pip install rf-mcp[database]  # DatabaseLibrary
uv pip install rf-mcp[frontend]  # Django-based web dashboard
uv pip install rf-mcp[memory]    # Persistent semantic memory
uv pip install rf-mcp[all]       # Everything

# Or add all extras to the project and sync
uv add rf-mcp[all]
uv sync
```

---

## Step 4 — Initialize Browser Library (Playwright)

If you installed the `web` or `all` bundle, run this to download Playwright browsers:

```powershell
uv run rfbrowser init
```

You should see `rfbrowser init completed` when done.

---

## Step 5 — Configure Cline in VS Code

Open the Cline MCP settings file directly in VS Code:

```powershell
code "$env:APPDATA\Code\User\globalStorage\saoudrizwan.claude-dev\settings\cline_mcp_settings.json"
```

Paste the following config (update the path if your username or folder name differs):

```json
{
  "mcpServers": {
    "robotmcp": {
      "type": "stdio",
      "command": "uv",
      "args": [
        "run",
        "--directory",
        "C:\\Users\\YourUsername\\use-rfcmp",
        "robotmcp"
      ]
    }
  }
}
```

Save the file.

---

## Step 6 — Reload VS Code

Press `Ctrl+Shift+P` and run:

```
Developer: Reload Window
```

After reload, open the Cline panel. The `robotmcp` server should appear as connected.

---

## Step 7 — Test it

In the Cline chat panel, try this prompt:

```
Create a Robot Framework test for https://www.saucedemo.com that:
- Logs in with username "standard_user" and password "secret_sauce"
- Adds an item to the cart
- Verifies the cart badge shows 1
Use Browser Library. Execute it step by step.
```

---

## STDIO Mode Config Reference

For other MCP clients (Claude Desktop, Cursor, etc.):

```json
{
  "servers": {
    "robotmcp": {
      "type": "stdio",
      "command": "uv",
      "args": ["run", "--directory", "C:\\Users\\YourUsername\\use-rfcmp", "robotmcp"]
    }
  }
}
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `uv` not recognized after install | Close and reopen PowerShell |
| `rfbrowser` not found | Run `uv add robotframework-browser` first |
| MCP server not connecting in Cline | Check the directory path in `cline_mcp_settings.json` |
| Warning icons in Cline sidebar | Run `uv add rf-mcp` in your project folder first |

---

## Resources

- [rf-mcp on GitHub](https://github.com/manykarim/rf-mcp)
- [rf-mcp on PyPI](https://pypi.org/project/rf-mcp/)
- [Robot Framework docs](https://robotframework.org/)
- [Browser Library docs](https://marketsquare.github.io/robotframework-browser/Browser.html)
