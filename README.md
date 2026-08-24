<div align="center">

# 🧬 HealthDataHub (Medical & Fitness)
### *Next-Generation Genotype & Phenotype Health Intelligence Dashboard*

[![Flutter Version](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart Version](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![State Management](https://img.shields.io/badge/State-Provider-FF6F00?style=for-the-badge&logo=flutter&logoColor=white)](https://pub.dev/packages/provider)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-4CAF50?style=for-the-badge)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen.svg?style=for-the-badge)](https://github.com/)

<br/>

> **A futuristic, clinical-grade health monitoring and wellness intelligence application built in Flutter.**  
> Seamlessly bridges **genomic predispositions (Genotype)** with **live biometric indicators (Phenotype)** through high-fidelity 3D anatomical visualizations, dynamic curve charting, and cyberpunk-inspired diagnostics.

<br/>

---

</div>

## 📑 Table of Contents

- [🌟 Overview](#-overview)
- [✨ Key Features](#-key-features)
- [📱 App Architecture & Screens](#-app-architecture--screens)
- [🔬 Biomarkers & Clinical Modules](#-biomarkers--clinical-modules)
- [🎨 Design System & Aesthetics](#-design-system--aesthetics)
- [📂 Project Structure](#-project-structure)
- [🚀 Getting Started](#-getting-started)
- [🛠️ Tech Stack & Dependencies](#️-tech-stack--dependencies)
- [🗺️ Roadmap](#️-roadmap)
- [🤝 Contributing](#-contributing)
- [📄 License](#-license)

---

## 🌟 Overview

**HealthDataHub** is a cutting-edge mobile health application engineered to deliver personalized, data-driven medical insights. By combining genetic risk markers (such as the *SLC6A4* gene) with real-time phenotypic biomarkers (CBC, lipid panels, hormone levels), the app empowers users to monitor their vital systems and take preventative, longevity-focused actions.

Designed with an immersive **Dark Cyber-Medical UI**, the app leverages custom canvas rendering, interactive Bézier curves, radial speedometer gauges, and 3D organ modeling to transform complex health data into engaging, intuitive visualizations.

```
       ┌────────────────────────────────────────────────────────┐
       │                🧬 HealthDataHub Core                  │
       └───────────────────────────┬────────────────────────────┘
                                   │
         ┌─────────────────────────┴─────────────────────────┐
         ▼                                                   ▼
┌──────────────────┐                               ┌──────────────────┐
│  🔬 GENOTYPE     │                               │  🫀 PHENOTYPE    │
│  Inherited DNA   │                               │  Real-time Blood │
│  Risk Scores     │                               │  & Organ Status  │
└────────┬─────────┘                               └────────┬─────────┘
         │                                                   │
         └─────────────────────────┬─────────────────────────┘
                                   ▼
       ┌────────────────────────────────────────────────────────┐
       │  📊 Unified Clinical Insights & Longevity Diagnostics  │
       └────────────────────────────────────────────────────────┘
```

---

## ✨ Key Features

### 🫀 1. Interactive 3D Holographic Body & Organ Visualizer
- **Dual Mode Exploration**: Toggle between **Genotype** (genetic tendencies) and **Phenotype** (active physiological status).
- **Anatomical Mapping**: Explore interactive organ models on a glowing holographic pedestal:
  - 🧠 **Brain** (Cognitive & neurotransmitter balance)
  - 🫀 **Heart** (Cardiovascular condition & arterial elasticity)
  - 🫁 **Lungs** (Respiratory capacity & oxygen saturation)
  - 🫘 **Kidneys** (Renal filtration & electrolyte balance)
  - 🦴 **Bones & Spine** (Bone mineral density & structural alignment)
  - 🍽️ **Stomach & Intestines** (Gut microbiome & metabolic processing)
  - 🩺 **Liver & Bladder** (Detoxification pathways & fluid balance)
- **Dynamic Callout Annotations**: Contextual hotspots pointing to specific organs with live condition status.

### 📈 2. Precision Neurotransmitter & Hormone Tracking
- **Interactive Smooth Bézier Spline Charts**: Real-time rendering of diurnal circadian curves for **Dopamine**, **Serotonin**, and cortisol.
- **Dynamic Touch Scrubbing**: Slide along curve points to examine exact hour-by-hour hormone concentration levels.
- **Reference Risk Bands**: Visual zones for *Low*, *Optimal*, and *High* ranges with ambient neon glow effects.

### 🔬 3. Comprehensive Biomarker Deep-Dives
- **Clinical Grade Panels**: Complete Blood Count (CBC), Mentzer Index for thalassemia/iron deficiency screening, blood glucose, and lipid profiles.
- **Semi-Circle Radial Gauges & Speedometers**: High-precision custom painter dials displaying optimal, moderate, and critical thresholds.
- **Impacted Parameter Breakdown**: Actionable breakdowns of physiological indicators impacted by abnormal biomarker ranges.

### 🛡️ 4. Genetic Risk Engine & SLC6A4 Heart Score
- **Gene-to-Health Mapping**: Translates raw genomic polymorphisms into tangible cardiovascular and metabolic risk scores.
- **Evidence-Based Recommendations**: Tailored nutrition, lifestyle, and fitness protocols based on individual genotypic profiles.

---

## 📱 App Architecture & Screens

```mermaid
flowchart TD
    A[🚀 Splash Screen] --> B[🏠 Main Health Overview Dashboard]
    
    B -->|Toggle Mode| C{Phenotype vs Genotype}
    B -->|Select Organ| D[🫀 Organ Detail Screen]
    B -->|Open Drawer| E[📊 Organ Metrics Sidebar]
    
    D -->|Inspect Biomarker| F[🔬 Biomarker Detail Screen]
    D -->|Explore Cardiology| G[❤️ Heart Condition Overview]
    
    B -->|Navigate Hub| H[📑 My Page Hub]
    H --> I[🩸 Blood Health Overview Screen]
    H --> J[⚡ Dopamine & Hormone Screen]
    H --> K[🧬 Gene to Health Screen]
    H --> L[🌱 Genotype Wellness Screen]
    H --> M[🩺 SLC6A4 Heart Score Screen]
```

### Screen Directory Summary

| Screen | Description | Key Components |
|---|---|---|
| **`HealthOverviewScreen`** | Main cockpit dashboard | 3D body visualizer, holographic pedestal, organ callouts, segmented pill switcher |
| **`OrganDetailScreen`** | Detailed organ health diagnosis | Condition gauges, risk assessment cards, strengths & weaknesses lists |
| **`BiomarkerDetailScreen`** | In-depth biomarker analysis (e.g. Mentzer Index) | Semi-circle range gauge, reference intervals, impacted parameters |
| **`BloodHealthOverviewScreen`** | Full hematology & CBC monitoring | Blood component metrics, cell morphology cards, risk indicators |
| **`DopamineHormoneScreen`** | Neurochemical diurnal release tracking | Activity curve spline chart, touch scrubbing, neurotransmitter switcher |
| **`GeneToHealthScreen`** | Genetic predisposition analysis | Gene variants, SNP risk markers, personalized lifestyle recommendations |
| **`SLC6A4HeartScoreScreen`** | Serotonin transporter cardiovascular score | Radial speedometer gauge, autonomic tone score, intervention guides |

---

## 🎨 Design System & Aesthetics

HealthDataHub uses a bespoke **Dark Cyberpunk Medical Design System** featuring deep void backgrounds, neon luminescent accents, and glassmorphic card overlays.

### Color Palette

| Swatch | Color Name | Hex Code | Purpose |
|:---:|:---|:---:|:---|
| ⬛ | **Void Black (Background)** | `#070B0E` | Main scaffold canvas |
| 🪨 | **Dark Slate (Card Surface)** | `#13181C` | Elevated cards & drawers |
| 🟩 | **Neon Green (Primary Accent)** | `#00E599` | Optimal status, main buttons, health indicators |
| 🟦 | **Neon Cyan (Secondary Accent)** | `#00D2FF` | Active indicators, secondary accents, charts |
| 🟨 | **Warning Amber** | `#FFC700` | Moderate risk zones & notifications |
| 🟥 | **Alert Crimson** | `#FF4848` | High risk, critical thresholds, alert borders |
| 🫒 | **Deep Forest Teal** | `#0F4D38` | Ambient radial glows & background aura |

### Typography & Visual Style
- **Primary Typography**: [Google Fonts: Inter](https://fonts.google.com/specimen/Inter) — crisp, modern legibility.
- **Display Typography**: Modern geometric sans-serif for numerical metrics and clinical values.
- **Glassmorphism**: Translucent container borders (`#232D34`) with soft ambient gradient blurs.
- **60 FPS Animations**: Custom `AnimationController` transitions for smooth gauge fills and chart sweeps.

---

## 📂 Project Structure

```
healthdatahub/
├── 📁 assets/
│   └── 📁 images/                  # 3D organ models, cell illustrations, UI icons
├── 📁 lib/
│   ├── 📁 core/
│   │   ├── 📁 constants/
│   │   │   └── 📄 app_assets.dart  # Asset paths & image references
│   │   └── 📁 theme/
│   │       ├── 📄 app_colors.dart  # Dark cyberpunk color palette & gradients
│   │       ├── 📄 app_decorations.dart # Glassmorphic containers & borders
│   │       └── 📄 app_typography.dart  # Text styles & font weights
│   ├── 📁 models/
│   │   ├── 📄 activity_chart_model.dart # Hormone & neurotransmitter data models
│   │   ├── 📄 biomarker_model.dart      # Biomarker reference ranges & status
│   │   └── 📄 organ_data_model.dart     # Comprehensive organ clinical datasets
│   ├── 📁 providers/
│   │   └── 📄 health_data_provider.dart # Centralized state management (Provider)
│   ├── 📁 screens/
│   │   ├── 📁 my_page/
│   │   │   ├── 📄 blood_health_overview_screen.dart
│   │   │   ├── 📄 dopamine_hormone_screen.dart
│   │   │   ├── 📄 gene_to_health_screen.dart
│   │   │   ├── 📄 genotype_wellness_screen.dart
│   │   │   └── 📄 slc6a4_heart_score_screen.dart
│   │   ├── 📄 biomarker_detail_screen.dart
│   │   ├── 📄 health_overview_screen.dart
│   │   ├── 📄 heart_condition_overview_screen.dart
│   │   ├── 📄 my_page_hub_screen.dart
│   │   ├── 📄 organ_detail_screen.dart
│   │   ├── 📄 personalized_nutrition_landing_screen.dart
│   │   └── 📄 splash_screen.dart
│   ├── 📁 widgets/
│   │   ├── 📄 activity_curve_chart.dart       # Custom Bézier spline chart
│   │   ├── 📄 biomarker_chip.dart             # Status badge chips
│   │   ├── 📄 callout_tag_widget.dart         # Interactive organ hotspot pins
│   │   ├── 📄 dna_score_card.dart             # Genetic score card widget
│   │   ├── 📄 glowing_horizon_arc.dart        # Ambient neon curved backdrop
│   │   ├── 📄 holographic_pedestal.dart       # 3D rotating platform effect
│   │   ├── 📄 my_page_sidebar.dart            # Quick navigation drawer
│   │   ├── 📄 organ_metrics_sidebar.dart      # Slide-out organ vitals panel
│   │   ├── 📄 radial_speedometer_gauge.dart   # Custom painted radial gauge
│   │   ├── 📄 risk_assessment_card.dart       # Metric evaluation card
│   │   ├── 📄 segmented_pill_switch.dart      # Genotype/Phenotype switch
│   │   └── 📄 semi_circle_range_gauge.dart    # Semi-circle biomarker gauge
│   └── 📄 main.dart                           # App entry point & theme configuration
├── 📄 pubspec.yaml                            # Dependencies & asset manifests
└── 📄 README.md                               # Project documentation
```

---

## 🚀 Getting Started

### Prerequisites

Make sure you have the following installed on your machine:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`^3.12.2` or later)
- [Dart SDK](https://dart.dev/get-dart)
- [Android Studio](https://developer.android.com/studio) / [Xcode](https://developer.apple.com/xcode/) / [VS Code](https://code.visualstudio.com/) with Flutter extensions

### Installation & Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/healthdatahub.git
   cd healthdatahub
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Verify Flutter environment:**
   ```bash
   flutter doctor
   ```

4. **Launch the application:**
   ```bash
   # Run on connected device / emulator
   flutter run

   # Or run with release mode for optimal 60fps performance
   flutter run --release
   ```

---

## 🛠️ Tech Stack & Dependencies

- **Framework**: [Flutter](https://flutter.dev) (v3.x / Material 3)
- **Language**: [Dart](https://dart.dev)
- **State Management**: [`provider`](https://pub.dev/packages/provider) (`^6.1.2`)
- **Typography**: [`google_fonts`](https://pub.dev/packages/google_fonts) (`^6.2.1`)
- **Vector Graphics**: [`flutter_svg`](https://pub.dev/packages/flutter_svg) (`^2.0.10+1`)
- **App Launcher Customization**: [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons)
- **Custom Visualizations**: Flutter `CustomPainter` & `Canvas` APIs (Radial gauges, Spline charts, Horizon arcs)

---

## 🗺️ Roadmap

- [x] Complete 3D organ mapping and anatomical hotspot callouts
- [x] Interactive neurotransmitter (Dopamine/Serotonin) Bézier curve charting
- [x] Clinical biomarker range evaluation with semi-circle gauges
- [x] Genotype vs Phenotype dual-mode dashboard
- [ ] 🔗 Integration with Bluetooth Smart Health Wearables (Apple HealthKit / Google Health Connect)
- [ ] 🤖 AI-driven longevity recommendations based on continuous biomarker trends
- [ ] 📊 Exportable clinical PDF health reports for medical practitioners
- [ ] 🌐 Multi-language localization (i18n)

---

## 🤝 Contributing

Contributions make the open-source community an incredible place to learn, inspire, and create. Any contributions you make are **greatly appreciated**!

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for more information.

---

<div align="center">

Made with 💚 and precision for the future of **Digital Health & Longevity Intelligence**.

⭐ *If you find this project inspiring, please give it a star!* ⭐

</div>
