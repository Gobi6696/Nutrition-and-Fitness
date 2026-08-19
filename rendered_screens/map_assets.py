import os
import shutil
from PIL import Image

src_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\figma_extracted"
dst_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\images"
os.makedirs(dst_dir, exist_ok=True)

# Key High-Res 3D Models & Icons identified from Figma:
# 1. 3D Heart (1024x1024 / 512x512 with red/cardiac rendering)
# 2. 3D Lungs (respiratory system with cyan/blue or natural render)
# 3. 3D Brain
# 4. 3D Kidneys
# 5. 3D Bones / Spine
# 6. 3D Stomach
# 7. 3D Intestine
# 8. DNA Helix (3D Glowing genetic helix)
# 9. Main Body Anatomy / Red Blood Cells Platelets cluster

# Let's inspect the files and list their sizes
files = os.listdir(src_dir)
print(f"Total source assets: {len(files)}")

# 1024x1024 Models:
models_1024 = [f for f in files if "1024" in f or (os.path.isfile(os.path.join(src_dir, f)) and not f.endswith('.html') and not f.endswith('.py') and Image.open(os.path.join(src_dir, f)).size == (1024, 1024))]
print("1024x1024 models:", len(models_1024))
for m in models_1024:
    im = Image.open(os.path.join(src_dir, m))
    print(f"  {m} -> {im.size}, mode={im.mode}")

# 512x512 Models & Icons:
models_512 = [f for f in files if os.path.isfile(os.path.join(src_dir, f)) and not f.endswith('.html') and not f.endswith('.py') and Image.open(os.path.join(src_dir, f)).size == (512, 512)]
print("512x512 models/icons:", len(models_512))
