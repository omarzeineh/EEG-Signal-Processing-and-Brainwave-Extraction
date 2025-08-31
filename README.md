# EEG Signal Processing and Brainwave Extraction

This repository contains MATLAB code and a GUI application for processing **EEG (Electroencephalography) signals**.  
The project extracts **Delta, Theta, Alpha, Beta, and Gamma** brainwaves and provides both **time-domain** and **frequency-domain** visualizations.  

---

## 🚀 Features
- Load EEG signals from `.edf` files using MATLAB’s `edfread()`.
- Preprocessing to remove:
  - **Baseline wander** (high-pass filter at 0.5 Hz)  
  - **Powerline interference** (notch filter at 50 Hz)  
- Extraction of **brainwave frequency bands**:
  - Delta (0.5 – 4 Hz)  
  - Theta (4 – 8 Hz)  
  - Alpha (8 – 12 Hz)  
  - Beta (12 – 35 Hz)  
  - Gamma (> 35 Hz)  
- **Power Spectral Density (PSD)** computation for each band.
- **Graphical User Interface (GUI)** built with MATLAB App Designer for user-friendly interaction.

---

## 📂 Project Files
- `DSP_GUI.mlapp` → MATLAB GUI application.  
- `DSP_Project_Report.pdf` → Full project report with methodology, design process, testing, and results.  

---

## 🖥️ How to Use
1. Open `DSP_GUI.mlapp` in **MATLAB App Designer**.  
2. Load your `.edf` EEG dataset.  
3. Run preprocessing and waveform extraction.  
4. Visualize waveforms in time domain, frequency domain, and their PSD.  

---

## ⚠️ Important Note
When this project was first implemented, I did **not** know about `fftshift`, so the frequency spectrum was initially displayed incorrectly.  
This has since been **fixed** by applying `fftshift(fft(signal))` to properly center the frequency-domain representation.

---

## 📊 Results
- Clear visualization of EEG signals before and after preprocessing.  
- Accurate extraction of Delta, Theta, Alpha, Beta, and Gamma waveforms.  
- GUI provides an easy interface for non-experts to explore EEG data.  

---

## 📖 References
For details, see the full [DSP Project Report](./DSP_Project_Report.pdf).

---

## 🔮 Future Work
- Improve filtering techniques (adaptive filtering, wavelet methods).  
- Expand dataset for greater generalizability.  
- Integrate with machine learning models for automated brain state classification.  
