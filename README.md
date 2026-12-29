[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000737-blue)](https://doi.org/10.82901/nemar.nm000737)

# Dataset of natural conversations about appearance using fNIRS

This BIDS-NIRS dataset contains raw continuous-wave fNIRS intensity recordings from 31 participants. Each participant has one continuous SNIRF file, for 31 recordings and 13.868 hours in total. There are no separate session folders.

## Source

Yinying Hu (2025). *Dataset of natural conversations about appearance using fNIRS*. [Open Science Framework](https://osf.io/hmvsu), DOI [10.17605/osf.io/hmvsu](https://doi.org/10.17605/osf.io/hmvsu). The source version is identified by the OSF project modification timestamp (2025-05-16T01:17:23.050247 UTC). OSF gives no numbered release for this DOI. The data are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Please cite the data release and [Hu et al. (2025), Scientific Data](https://doi.org/10.1038/s41597-025-05574-9).

## File layout

Each participant directory contains a nirs folder with the recording, acquisition metadata, channel and optode tables, coordinates and events. The root participant table describes the cohort. The derivatives folder contains the montage and NeuralReport.

## Scope and acquisition

All 31 recording folders in the OSF fNIRS data collection contributed one SNIRF file each. Alternate Homer and NIRx formats, behavioral measures, questionnaires, conversation transcripts and source analysis files remain on OSF. The participant table includes a BIDS label, age and sex.

The paper reports 40 source–detector pairs on a NIRSport system with 16 sources and 16 detectors. Each pair yields two intensity channels at 760 and 850 nm, giving 80 channels per recording. The paper rounds the sampling frequency to 7.6 Hz. The SNIRF time vectors give 7.62939453125 Hz, recorded as 7.62939 Hz in the sidecars. The manufacturer field follows the SNIRF headers (NIRx Medizintechnik GmbH). The paper names Hanxiang Company for the same model.

Eight channel rows are marked `bad` in `*_channels.tsv`: `S1_D3` and `S2_D3` at both wavelengths in `sub-p015`, `S14_D16` at both wavelengths and `S16_D15` at 760 nm in `sub-p012`, and `S16_D15` at 760 nm in `sub-p020`. For at least half of the recording they receive less than 1 % of its typical light, and two tests find no heartbeat. Seven more rows are as dark but stay `good`: six show a heartbeat in the second test (`S8_D7` and `S16_D15` at 760 nm in `sub-p004` and `sub-p008`, `S6_D7` at both wavelengths in `sub-p009`), and `S6_D6` at 760 nm lies in `sub-p018`, where it cannot be tested reliably.

The conversion preserves the intensity samples and relative time vectors. SNIRF subject tags use study labels. Measurement dates and times are fixed placeholders. The montage derivative supplies template coordinates separately from the raw recordings.

## Task and events

The label `task-conversation` covers three five-minute conversations with a confederate in order. The pre-test and post-test conversations cover neutral topics. The intervening “fat talk” focuses on appearance. The event tables retain 331 source markers across the recordings. The trial types 1, 2, 4, 8 and 255 are instrument codes. Marker durations describe the triggers, not the length of a conversation. The codes alone do not establish the conversation boundaries.

## Ethics and consent

The [study methods](https://pmc.ncbi.nlm.nih.gov/articles/PMC12381086/) state

> This study received ethical approval from the Human Participants Ethics Committee of Shanghai Normal University (2022-069).

> All participants provided informed consent and voluntarily agreed to take part in the study. The consent explicitly included permission for the anonymous and open publication of their data, including interview transcripts.
