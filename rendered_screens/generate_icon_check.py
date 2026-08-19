import os
from PIL import Image

images_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\images"
figma_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\figma_extracted"

html = """<!DOCTYPE html>
<html>
<head>
<style>
body { background: #0F1316; color: #FFF; font-family: sans-serif; padding: 20px; }
h1, h2 { color: #00F0FF; }
.grid { display: flex; flex-wrap: wrap; gap: 16px; margin-bottom: 40px; }
.card { background: #1C2329; border: 1px solid #2E3842; border-radius: 12px; padding: 12px; width: 180px; text-align: center; }
.card img { max-width: 150px; max-height: 150px; object-fit: contain; background: #0A0D0F; border-radius: 8px; }
.title { font-weight: bold; font-size: 13px; color: #39FF14; margin-top: 8px; word-break: break-all; }
.meta { font-size: 11px; color: #8A99A8; margin-top: 4px; }
</style>
</head>
<body>
<h1>1. Currently Used in assets/images/</h1>
<div class="grid">
"""

for f in sorted(os.listdir(images_dir)):
    fp = os.path.join(images_dir, f)
    if os.path.isfile(fp):
        try:
            im = Image.open(fp)
            html += f"""
<div class="card">
  <img src="{fp}" />
  <div class="title">{f}</div>
  <div class="meta">{im.size[0]}x{im.size[1]}</div>
</div>
"""
        except:
            pass

html += """
</div>
<h1>2. All Extracted from Figma (assets/figma_extracted/)</h1>
<div class="grid">
"""

for f in sorted(os.listdir(figma_dir)):
    fp = os.path.join(figma_dir, f)
    if os.path.isfile(fp) and not f.endswith('.html') and not f.endswith('.py'):
        try:
            im = Image.open(fp)
            html += f"""
<div class="card">
  <img src="{fp}" />
  <div class="title">{f}</div>
  <div class="meta">{im.size[0]}x{im.size[1]}</div>
</div>
"""
        except:
            pass

html += """
</div>
</body>
</html>
"""

with open(r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\rendered_screens\icon_mapping_check.html", "w", encoding="utf-8") as out:
    out.write(html)

print("Generated icon_mapping_check.html")
