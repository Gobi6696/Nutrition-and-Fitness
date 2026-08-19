import os
import shutil
from PIL import Image

src_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\lib\filesdata\Assets"
dst_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\images"
os.makedirs(dst_dir, exist_ok=True)

official_mapping = {
    # 3D Organs & Stage
    "heart_3d.png": "heart-organ.png",
    "lungs_3d.png": "lungs-organ-1.png",
    "kidneys_3d.png": "kidney-organ-1.png",
    "brain_3d.png": "brain-organ-1.png",
    "bones_3d.png": "spine--1.png",
    "stomach_3d.png": "stomach-organ-1.png",
    "intestine_3d.png": "intestine-organ-1.png",
    "body_model.png": "Frame 1321314326.png",
    "body_model_alt.png": "Frame 1321314327.png",

    # Sidebar Icons
    "heart_icon.png": "heart-organ-3.png",
    "lungs_icon.png": "lungs-organ-3.png",
    "kidneys_icon.png": "kidney-organ-3.png",
    "brain_icon.png": "brain-organ-3.png",
    "bones_icon.png": "spine--3.png",
    "stomach_icon.png": "stomach-organ-3.png",
    "intestine_icon.png": "intestine-organ-3.png",
}

print("Applying official assignment assets mapping:")
for target_name, src_name in official_mapping.items():
    src_path = os.path.join(src_dir, src_name)
    dst_path = os.path.join(dst_dir, target_name)
    if os.path.exists(src_path):
        shutil.copyfile(src_path, dst_path)
        im = Image.open(dst_path)
        sz = os.path.getsize(dst_path)
        print(f"  [OK] {target_name} <- {src_name} ({im.size}, {sz} bytes)")
    else:
        print(f"  [MISSING] {src_name}")

print("\nOfficial assets mapping completed successfully!")
