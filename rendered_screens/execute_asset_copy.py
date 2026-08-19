import os
import shutil
from PIL import Image

src_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\figma_extracted"
dst_dir = r"c:\Users\Goodhearts-admin\StudioProjects\healthdatahub\assets\images"
os.makedirs(dst_dir, exist_ok=True)

# Also let's find the large 3D Body / Red Blood Cells & DNA Helix:
# Large files:
# 69d1cda1e4a9adc99833684cc8f3cbb0d9311224.png (2504x1620)
# a4490b4c5962b5a7f2295241bbc9afcd72ac52b4.png (870x1782)
# 5ca5b84a94d0a0385d522fb9d89601f288dc5662.png (1500x811)
# caec6c3f78f7805c486c979f08e0ec7b3f5f8f7f.png (936x929)
# fc1d5337fef0af5414731e57f55f572b794d9351.png (874x862)
# dbc0acec7716c3ceb0dbb03a2bc14a7cedc80a51.png (1080x1073)

# 1024x1024 3D Organ models:
# 17f901b60324ea1cfbfbbb4bb57a30979444062d.png -> Heart 3D
# 6ae4432178f647a4cfaee5d56ec9d1f21027c02e.png -> Lungs 3D / Cyan render
# 695b1d1baec23b84d4aed48ca05791458b7c8b16.png -> Brain 3D
# 1fcadbd0787ac86ce7fd807dd8af949fceb5ab2d.png -> Kidneys 3D
# 7827e362abcf218aa6249a0480e1fac864473907.png -> Bones 3D
# da6760f016124789b9a4378b549f70f0727f8978.png -> Stomach 3D
# ee2fc43643dee84af372a6bf0c464e5ff57c772b.png -> Intestine 3D

# 512x512 Organ icons:
# 4fe6a9d7a66496c70356001780cfbe09990d87d2.png -> lungs_icon.png
# a5b53df2b6fa7e43698521761b05a77593d79782.png -> heart_icon.png
# 46a6e977dbf6350a5af04d82fd7082b006bb1837.png -> brain_icon.png
# ca44c2170a3292f6a2ba602599512a3847aa0aaf.png -> kidneys_icon.png
# 10441a679c3a030006716b3b733e13433ef798bf.png -> bones_icon.png
# 4640741c66d92779cd8b47f5bceb40933e418cfa.png -> stomach_icon.png
# 089e9bfdc46b2258bb25d99ecc8953b3dde00ba1.png -> intestine_icon.png
# 47b26bdd92a0a8cfc282a9c553e8f378db965ad7.png -> liver_icon.png
# 7a37cbf5dcf8706d6d533e1f32af5efde4fc2a0e.png -> bladder_icon.png

mapping = {
    # 3D Organs (1024x1024)
    "heart_3d.png": "17f901b60324ea1cfbfbbb4bb57a30979444062d.png",
    "lungs_3d.png": "6ae4432178f647a4cfaee5d56ec9d1f21027c02e.png",
    "brain_3d.png": "695b1d1baec23b84d4aed48ca05791458b7c8b16.png",
    "kidneys_3d.png": "1fcadbd0787ac86ce7fd807dd8af949fceb5ab2d.png",
    "bones_3d.png": "7827e362abcf218aa6249a0480e1fac864473907.png",
    "stomach_3d.png": "da6760f016124789b9a4378b549f70f0727f8978.png",
    "intestine_3d.png": "ee2fc43643dee84af372a6bf0c464e5ff57c772b.png",

    # Sidebar Icons (512x512 / transparent)
    "heart_icon.png": "a5b53df2b6fa7e43698521761b05a77593d79782.png",
    "lungs_icon.png": "4fe6a9d7a66496c70356001780cfbe09990d87d2.png",
    "brain_icon.png": "46a6e977dbf6350a5af04d82fd7082b006bb1837.png",
    "kidneys_icon.png": "ca44c2170a3292f6a2ba602599512a3847aa0aaf.png",
    "bones_icon.png": "10441a679c3a030006716b3b733e13433ef798bf.png",
    "stomach_icon.png": "4640741c66d92779cd8b47f5bceb40933e418cfa.png",
    "intestine_icon.png": "089e9bfdc46b2258bb25d99ecc8953b3dde00ba1.png",
    "liver_icon.png": "47b26bdd92a0a8cfc282a9c553e8f378db965ad7.png",
    "bladder_icon.png": "7a37cbf5dcf8706d6d533e1f32af5efde4fc2a0e.png",

    # Stage Body Anatomy & DNA (High Res)
    "dna_helix.png": "caec6c3f78f7805c486c979f08e0ec7b3f5f8f7f.png",
    "body_model.png": "a4490b4c5962b5a7f2295241bbc9afcd72ac52b4.png",
    "body_model_alt.png": "a4490b4c5962b5a7f2295241bbc9afcd72ac52b4.png",
}

print(f"Copying {len(mapping)} verified assets from Figma...")
for target_name, src_name in mapping.items():
    src_path = os.path.join(src_dir, src_name)
    dst_path = os.path.join(dst_dir, target_name)
    if os.path.exists(src_path):
        shutil.copyfile(src_path, dst_path)
        sz = os.path.getsize(dst_path) / 1024
        print(f"  -> {target_name} ({sz:.1f} KB) copied from {src_name}")
    else:
        print(f"  [MISSING] {src_name}")

print("\nAsset replacement complete!")
