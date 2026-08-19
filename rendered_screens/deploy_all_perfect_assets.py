import os
import shutil
from PIL import Image

figma_src = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\figma_extracted"
filesdata_src = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\lib\filesdata\Assets"
dst_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\images"
os.makedirs(dst_dir, exist_ok=True)

# 1. 3D Large Models (1024x1024 & 870x1782 HD from Figma)
large_models = {
    "body_model.png": (figma_src, "a4490b4c5962b5a7f2295241bbc9afcd72ac52b4.png"), # Skeleton 3D Body
    "body_model_alt.png": (figma_src, "a4490b4c5962b5a7f2295241bbc9afcd72ac52b4.png"),
    "heart_3d.png": (figma_src, "17f901b60324ea1cfbfbbb4bb57a30979444062d.png"), # Heart 3D 1024x1024
    "lungs_3d.png": (figma_src, "6ae4432178f647a4cfaee5d56ec9d1f21027c02e.png"), # Lungs 3D 1024x1024
    "brain_3d.png": (figma_src, "695b1d1baec23b84d4aed48ca05791458b7c8b16.png"), # Brain 3D 1024x1024
    "kidneys_3d.png": (figma_src, "1fcadbd0787ac86ce7fd807dd8af949fceb5ab2d.png"), # Kidneys 3D 1024x1024
    "bones_3d.png": (figma_src, "7827e362abcf218aa6249a0480e1fac864473907.png"), # Bones/Spine 3D 1024x1024
    "stomach_3d.png": (figma_src, "da6760f016124789b9a4378b549f70f0727f8978.png"), # Stomach 3D 1024x1024
    "intestine_3d.png": (figma_src, "ee2fc43643dee84af372a6bf0c464e5ff57c772b.png"), # Intestine 3D 1024x1024
    "dna_helix.png": (figma_src, "caec6c3f78f7805c486c979f08e0ec7b3f5f8f7f.png"), # DNA Helix 936x929
}

# 2. Sidebar Icons (Accurate Clean Icons)
sidebar_icons = {
    "heart_icon.png": (filesdata_src, "heart-organ-3.png"),
    "lungs_icon.png": (filesdata_src, "lungs-organ-3.png"),
    "kidneys_icon.png": (filesdata_src, "kidney-organ-3.png"),
    "brain_icon.png": (filesdata_src, "brain-organ-3.png"),
    "bones_icon.png": (filesdata_src, "spine--3.png"),
    "stomach_icon.png": (filesdata_src, "stomach-organ-3.png"),
    "intestine_icon.png": (filesdata_src, "intestine-organ-3.png"),
    "liver_icon.png": (figma_src, "47b26bdd92a0a8cfc282a9c553e8f378db965ad7.png"),
    "bladder_icon.png": (figma_src, "7a37cbf5dcf8706d6d533e1f32af5efde4fc2a0e.png"),
}

print("=== 1. Deploying Large 3D Models ===")
for target_name, (src_folder, src_file) in large_models.items():
    s_path = os.path.join(src_folder, src_file)
    d_path = os.path.join(dst_dir, target_name)
    shutil.copyfile(s_path, d_path)
    im = Image.open(d_path)
    sz_kb = os.path.getsize(d_path) / 1024
    print(f"  [3D MODEL] {target_name}: {im.size} ({sz_kb:.1f} KB)")

print("\n=== 2. Deploying Clean Sidebar Icons ===")
for target_name, (src_folder, src_file) in sidebar_icons.items():
    s_path = os.path.join(src_folder, src_file)
    d_path = os.path.join(dst_dir, target_name)
    shutil.copyfile(s_path, d_path)
    im = Image.open(d_path)
    sz_kb = os.path.getsize(d_path) / 1024
    print(f"  [ICON] {target_name}: {im.size} ({sz_kb:.1f} KB)")

print("\nAll assets deployed successfully!")
