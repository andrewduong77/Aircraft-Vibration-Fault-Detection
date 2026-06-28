Aircraft Vibration Fault Detection System (MATLAB R2015a Compatible)
A complete MATLAB‑based system for aircraft vibration analysis and fault detection. This project simulates realistic structural and engine vibration signatures, extracts frequency‑domain features using FFT, and classifies multiple fault conditions using a multi‑class ECOC‑SVM model compatible with MATLAB R2015a. Includes real‑time visualization and an IEEE‑style engineering report suitable for aerospace recruiters.

Overview
Modern aircraft rely on vibration‑based diagnostics to detect structural degradation, rotating‑machinery faults, and abnormal operating conditions. This repository provides a complete, reproducible MATLAB workflow that demonstrates these principles using synthetic vibration data.

The system models wing bending, fuselage torsion, and engine harmonics, introduces realistic fault signatures, extracts spectral features, and classifies faults with high accuracy. It is designed for engineering portfolios, aerospace interviews, and academic demonstration.

Features
Synthetic vibration signal generation  
Wing bending, fuselage torsion, engine harmonics, and noise modeling.

Five fault conditions  
Normal, unbalanced fan, loose panel, cracked bracket, bearing wear.

FFT‑based feature extraction  
RMS, peak‑to‑peak, kurtosis, skewness, dominant frequencies, bandpower.

Multi‑class ECOC‑SVM classifier  
Fully compatible with MATLAB R2015a’s binary‑SVM limitation.

Real‑time vibration monitoring demo  
Streaming time‑domain and frequency‑domain visualization.

IEEE‑style engineering report  
Professional documentation aligned with aerospace industry standards.

Project Structure
Code
Aircraft_Vibration_Project/
│
├── MATLAB_Code/
│   ├── run_vibration_fault_project.m
│   ├── generate_vibration_signal.m
│   ├── extract_vibration_features.m
│   ├── real_time_vibration_demo.m
│
├── Figures/
│   ├── time_signals.png
│   ├── spectra.png
│   ├── confusion_matrix.png
│
└── Report/
    ├── Aircraft_Vibration_Fault_Detection_Report.docx
    └── Aircraft_Vibration_Fault_Detection_Report.pdf
Technical Summary
This project models aircraft vibration behavior using sinusoidal structural modes and engine harmonics. Faults are introduced by modifying amplitude, frequency, or noise characteristics. Ten frequency‑domain features are extracted from each signal, and a multi‑class ECOC‑SVM classifier is trained to identify fault types.

The system achieves 97.5% classification accuracy and includes a real‑time visualization module that simulates onboard vibration monitoring.

Applications
Aerospace structural health monitoring

Engine vibration diagnostics

Predictive maintenance

Engineering portfolio / interview demonstration

Academic vibration analysis projects

Requirements
MATLAB R2015a or newer

No additional toolboxes required

How to Run
Clone the repository

Open MATLAB R2015a

Run:

Code
run_vibration_fault_project
View generated figures and real‑time demo

Open the IEEE report in the Report/ folder

Interview Talking Points
Use these during aerospace interviews:

“This project simulates realistic aircraft vibration signatures and uses machine learning to detect structural and mechanical faults.”

“I modeled wing bending, fuselage torsion, and engine harmonics using sinusoidal vibration modes.”

“I implemented FFT‑based feature extraction to capture spectral characteristics of faults.”

“I used ECOC‑SVM because MATLAB R2015a only supports binary SVMs — this shows I can work within legacy engineering environments.”

“The classifier achieved 97.5% accuracy across five fault types.”

“The real‑time demo simulates how onboard vibration sensors stream data during flight.”

“This project demonstrates both engineering fundamentals and practical implementation skills relevant to aerospace vibration diagnostics.”

Author
Andrew — Electrical Engineering Graduate
Irving, Texas, USA

References
Aircraft structural dynamics

Modal analysis

FFT signal processing

Machine learning for fault detection