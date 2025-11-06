# Alzheimer Disease - Image Processing Project

Repository: [Alexden28/Alzheimer-Desease](https://github.com/Alexden28/Alzheimer-Desease)

## Description

This repository contains an image processing project focused on the diagnosis and analysis of Alzheimer's Disease, primarily using MATLAB. The aim is to process medical images, extract relevant features, and classify them to support early recognition of the disease.

The repository includes:

- MATLAB source code for segmentation, feature extraction, and classification.
- Technical documentation and presentations in PDF and PowerPoint format.
- Processed image datasets (.mat) and reference scientific publications.

## Main Files

- `main.m`: Main script that organizes the workflow of the project.
- `feature_extraction.m`: Functions for extracting features from medical images.
- `segmentation_kmeans.m`: K-means segmentation algorithm to isolate regions of interest.
- `classification_random_forest.m`: Random Forest-based image classification.
- `edgeImages.mat`: Dataset of images with extracted contours.
- `Presentazione_Progetto_Image_Processing.pptx` & `Progetto Image Processing.pdf`: Technical documentation and project presentation.
- `s44163-024-00106-7.pdf`: Reference scientific article.

## Features

- **Image segmentation** using unsupervised clustering to highlight significant areas.
- **Feature extraction** (statistics, edge detection) from medical images.
- **Automated classification** (Random Forest) to distinguish pathological images.
- **Documentation and workflow overview** for easy replication or extension of the project.

## Requirements

- MATLAB (latest version recommended, with Image Processing Toolbox).
- Medical image dataset (e.g., MRI, partially provided in the repository).

## Getting Started

1. Clone the repository:
   ```
   git clone https://github.com/Alexden28/Alzheimer-Desease.git
   ```
2. Open MATLAB in the project folder.
3. Run `main.m` to start the complete analysis.

## Further Materials

- [Project Presentation (PowerPoint)](https://github.com/Alexden28/Alzheimer-Desease/blob/main/Presentazione_Progetto_Image_Processing.pptx)
- [Technical Documentation (PDF)](https://github.com/Alexden28/Alzheimer-Desease/blob/main/Progetto%20Image%20Processing.pdf)
- [Reference Article (PDF)](https://github.com/Alexden28/Alzheimer-Desease/blob/main/s44163-024-00106-7.pdf)

## Author

- [Alexden28](https://github.com/Alexden28)

---
**Note:** This project is intended for educational and research purposes. It is not meant for clinical use without verification by professionals.
