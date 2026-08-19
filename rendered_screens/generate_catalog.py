import os
from PIL import Image

figma_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\figma_extracted"
filesdata_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\lib\filesdata\Assets"

html = """<!DOCTYPE html>
<html>
<head>
<style>
body { background: #0b0e11; color: #fff; font-family: -apple-system, sans-serif; padding: 20px; }
h1, h2 { color: #00F0FF; }
.section { display: flex; flex-wrap: wrap; gap: 16px; margin-bottom: 30px; }
.card { background: #161c22; border: 1px solid #28333e; border-radius: 12px; padding: 12px; width: 220px; text-align: center; }
.card img { max-width: 190px; max-height: 190px; object-fit: contain; background: #050708; border-radius: 8px; }
.card .title { font-weight: bold; font-size: 12px; color: #39FF14; margin-top: 6px; word-break: break-all; }
.card .meta { font-size: 11px; color: #8A99A8; }
</style>
</head>
<body>
<h1>Visual Organ & 3D Models Catalog</h1>

<h2>1. All 1024x1024 & Large 3D Models in Figma</h2>
<div class="section">
"""

large_figma = [
    "a4490b4c5962b5a7f2295241bbc9afcd72ac52b4.png", # 870x1782
    "2da555f596d43ce3a9e90affb4a9509b1917ceb8.jpg", # 1399x2499
    "69d1cda1e4a9adc99833684cc8f3cbb0d9311224.png", # 2504x1620
    "5ca5b84a94d0a0385d522fb9d89601f288dc5662.png", # 1500x811
    "caec6c3f78f7805c486c979f08e0ec7b3f5f8f7f.png", # 936x929
    "fc1d5337fef0af5414731e57f55f572b794d9351.png", # 874x862
    "dbc0acec7716c3ceb0dbb03a2bc14a7cedc80a51.png", # 1080x1073
    "17f901b60324ea1cfbfbbb4bb57a30979444062d.png",
    "1a7069e032c5a55462fa9bc1defd36ab15e278b1.png",
    "1fcadbd0787ac86ce7fd807dd8af949fceb5ab2d.png",
    "311756557fc49eed5f0092968f14db3ba9673143.png",
    "3b407424200d82cfa73fdffa49ad2531a7990b7a.png",
    "695b1d1baec23b84d4aed48ca05791458b7c8b16.png",
    "6ae4432178f647a4cfaee5d56ec9d1f21027c02e.png",
    "7827e362abcf218aa6249a0480e1fac864473907.png",
    "94c63fe003f92967269da503a1e76fe5182806f6.png",
    "9aef7be0c721a92ed569e51e97e9faefba553b10.png",
    "b9baac7759066760bfb5c7e6f60e375228314e36.png",
    "da6760f016124789b9a4378b549f70f0727f8978.png",
    "ee2fc43643dee84af372a6bf0c464e5ff57c772b.png",
]

for f in large_figma:
    fp = os.path.join(figma_dir, f)
    if os.path.exists(fp):
        im = Image.open(fp)
        html += f"""
<div class="card">
  <img src="{fp}" />
  <div class="title">{f}</div>
  <div class="meta">{im.size[0]}x{im.size[1]} ({os.path.getsize(fp)/1024:.1f} KB)</div>
</div>
"""

html += """
</div>
<h2>2. Original Assets in lib/filesdata/Assets/</h2>
<div class="section">
"""

for f in sorted(os.listdir(filesdata_dir)):
    if f.endswith('.png'):
        fp = os.path.join(filesdata_dir, f)
        im = Image.open(fp)
        html += f"""
<div class="card">
  <img src="{fp}" />
  <div class="title">{f}</div>
  <div class="meta">{im.size[0]}x{im.size[1]} ({os.path.getsize(fp)/1024:.1f} KB)</div>
</div>
"""

html += """
</div>
</body>
</html>
"""

with open(r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\rendered_screens\visual_organ_catalog.html", "w", encoding="utf-8") as out:
    out.write(html)

print("Saved visual catalog to rendered_screens/visual_organ_catalog.html")
