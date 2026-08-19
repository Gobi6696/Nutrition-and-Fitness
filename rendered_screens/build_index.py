import os
import json
from PIL import Image

extracted_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\figma_extracted"
files = sorted(os.listdir(extracted_dir))

html = """<!DOCTYPE html>
<html>
<head>
<style>
body { background: #12161A; color: #E0E6ED; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; padding: 20px; }
h1 { color: #00F0FF; }
.grid { display: flex; flex-wrap: wrap; gap: 16px; }
.card { background: #1C2329; border: 1px solid #2E3842; border-radius: 12px; padding: 12px; width: 220px; text-align: center; box-shadow: 0 4px 12px rgba(0,0,0,0.5); }
.card img { max-width: 200px; max-height: 180px; object-fit: contain; background: #0A0D0F; border-radius: 8px; }
.meta { font-size: 11px; color: #8A99A8; margin-top: 8px; word-break: break-all; }
.title { font-weight: bold; font-size: 12px; color: #FFF; margin-top: 4px; }
</style>
</head>
<body>
<h1>Figma Extracted Assets Overview</h1>
<div class="grid">
"""

categories = {}

for f in files:
    fp = os.path.join(extracted_dir, f)
    try:
        im = Image.open(fp)
        w, h = im.size
        fmt = im.format
        sz_kb = os.path.getsize(fp) / 1024
        html += f"""
<div class="card">
  <img src="{fp}" />
  <div class="meta">{w}x{h} ({fmt}) &bull; {sz_kb:.1f} KB</div>
  <div class="title">{f}</div>
</div>
"""
    except Exception as e:
        pass

html += """
</div>
</body>
</html>
"""

with open(r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\rendered_screens\figma_assets_index.html", "w", encoding="utf-8") as out:
    out.write(html)

print("Generated figma_assets_index.html successfully with", len(files), "assets.")
