# Installing Into a Project

This skill lives at `~/dev/me/excalidraw`. To use it in a project, either copy or symlink it into the project's `.claude/skills/` directory.

## Option A: Symlink (recommended)

Updates to the skill source propagate automatically. Dependencies are shared.

```bash
cd /path/to/your/project
mkdir -p .claude/skills
ln -s ~/dev/me/excalidraw .claude/skills/excalidraw-diagram
```

## Option B: Copy

Creates an independent copy in the target project.

```bash
cd /path/to/your/project
mkdir -p .claude/skills
cp -r ~/dev/me/excalidraw .claude/skills/excalidraw-diagram
```

## Renderer Setup

Run once (or once per copy if using Option B):

```bash
cd ~/dev/me/excalidraw/references
uv sync
uv run playwright install chromium
```

Requires Python 3.11+ and [uv](https://docs.astral.sh/uv/).

## Verify

Create a minimal test file and render it:

```bash
cat > /tmp/test.excalidraw << 'EOF'
{
  "type": "excalidraw",
  "version": 2,
  "source": "https://excalidraw.com",
  "elements": [
    {
      "id": "test", "type": "rectangle",
      "x": 100, "y": 100, "width": 200, "height": 100,
      "strokeColor": "#1e3a5f", "backgroundColor": "#dbeafe",
      "fillStyle": "solid", "strokeWidth": 2, "roughness": 0,
      "opacity": 100, "angle": 0, "seed": 1, "version": 1,
      "isDeleted": false, "boundElements": null, "groupIds": [],
      "roundness": { "type": 3 }
    }
  ],
  "appState": { "viewBackgroundColor": "#ffffff", "gridSize": 20 },
  "files": {}
}
EOF

~/dev/me/excalidraw/references/render /tmp/test.excalidraw
```

If this produces `/tmp/test.png`, the renderer is working.

## WSL2 Notes

The renderer uses headless Chromium with flags specifically tuned for WSL2 (`--disable-dev-shm-usage`, `--disable-gpu`, `--no-sandbox`, `--single-process`). A hard 90-second timeout prevents hangs — if Chromium doesn't respond, the process is killed automatically.
