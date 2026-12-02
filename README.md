# dcm_qa_varian

Varian ARIA RadOnc. The 101 dose planes ascend from 0 to 250 mm in 2.5 mm steps. The unsigned 32-bit grid peaks at 2116094 × 0.0000375 = 79.353525 Gy.

Run `./batch.sh` with dcm2niix on PATH, or pass its executable path. The runner populates `In/` from NCI Imaging Data Commons on first use and verifies the SHA-256 on every run. To download only, run `./In/fetch.sh`.

The test converts the RT Dose grid into `Out/` and compares its complete NIfTI and JSON to `Ref/`, ignoring the converter version in the JSON. The reference voxels come from the DICOM pixel array in output axis order. The NIfTI scaling and transforms were checked against DoseGridScaling, PixelSpacing, ImageOrientationPatient, ImagePositionPatient and GridFrameOffsetVector.

SeriesInstanceUID `1.3.6.1.4.1.14519.5.2.1.337132488476568438964794321553967230469`.

## Attribution

Hong, J., Reyngold, M., Crane, C., Cuaron, J., Hajj, C., Mann, J., Zinovoy, M., Yorke, E., LoCastro, E., Apte, A. P., & Mageras, G. (2021). *Breath-hold CT and cone-beam CT images with expert manual organ-at-risk segmentations from radiation treatments of locally advanced pancreatic cancer* [Data set]. The Cancer Imaging Archive. [Dataset DOI](https://doi.org/10.7937/TCIA.ESHQ-4D90).

The source DICOM and derived NIfTI and JSON references are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Retain the data citation, license and policy link when redistributing them, identify any modifications, and pass these attribution requirements on to recipients. [TCIA data usage policy](https://www.cancerimagingarchive.net/data-usage-policies-and-restrictions/).

Accessed through NCI Imaging Data Commons. Fedorov et al. (2023), *National Cancer Institute Imaging Data Commons*, RadioGraphics. [IDC publication](https://doi.org/10.1148/rg.230180).
