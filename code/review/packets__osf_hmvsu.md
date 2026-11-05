# Review packet: osf_hmvsu

- cid: osf:hmvsu | family: snirf | census format: nirs; nirx; snirf | device: NIRx | licence: CC-BY-4.0 | census hours 13.87 | census participants 31
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/osf_hmvsu/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/911207ec88/scripts/fnirs_bids (commit 911207ec88)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/911207ec88/scripts/fnirs_bids/configs/osf_hmvsu.json

## Gate report
```json
{
 "id": "osf_hmvsu",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 901,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 620,
   "warning:JSON_KEY_RECOMMENDED": 280,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 31,
  "ok": 31,
  "data_exact": 31,
  "n_times_ok": 31,
  "time_equal": 31,
  "mne_ok": 31
 },
 "events": {
  "expected": 331,
  "tsv": 331,
  "src_stim_rows": 331,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 192,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 192,
 "bytes": 106545252,
 "subjects": 31,
 "hours": 13.868,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format snirf; formats seen {'snirf': 31, 'nirs': 31, 'nirx': 31, 'duplicates_by_fingerprint': 0, 'added_from_listing': 0, 'listing_copies': 0}; selected 31; ok 31; fail 0; subjects 31 (census measured unknown); hours 13.868; subject rules {'auto:folder': 31}
- errors: 0
- first and last recordings (of 31):
  - {"bids": "sub-p001/nirs/sub-p001_task-conversation_nirs.snirf", "n_times_src": 11655, "n_times_out": 11655, "n_ch_src": 80, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "snirf_stim", "fs": 7.62939, "duration_s": 1527.64, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 80}}
  - {"bids": "sub-p002/nirs/sub-p002_task-conversation_nirs.snirf", "n_times_src": 13254, "n_times_out": 13254, "n_ch_src": 80, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "snirf_stim", "fs": 7.62939, "duration_s": 1737.23, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 80}}
  - {"bids": "sub-p003/nirs/sub-p003_task-conversation_nirs.snirf", "n_times_src": 13040, "n_times_out": 13040, "n_ch_src": 80, "data_exact": true, "time_equal": true, "events_src": 8, "events_tsv": 8, "events_from": "snirf_stim", "fs": 7.62939, "duration_s": 1709.18, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 80}}
  - {"bids": "sub-p030/nirs/sub-p030_task-conversation_nirs.snirf", "n_times_src": 12920, "n_times_out": 12920, "n_ch_src": 80, "data_exact": true, "time_equal": true, "events_src": 11, "events_tsv": 11, "events_from": "snirf_stim", "fs": 7.62939, "duration_s": 1693.45, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 80}}
  - {"bids": "sub-p031/nirs/sub-p031_task-conversation_nirs.snirf", "n_times_src": 13352, "n_times_out": 13352, "n_ch_src": 80, "data_exact": true, "time_equal": true, "events_src": 11, "events_tsv": 11, "events_from": "snirf_stim", "fs": 7.62939, "duration_s": 1750.07, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 0, "kept_tags": 5, "extra_nirs_blocks": 0, "renamed_block": 0}, "notes": [], "types": {"NIRSCWAMPLITUDE": 80}}
- aggregates over recordings: {'data_exact': 31, 'time_equal': 31, 'mne_ok': 31, 'optodes_differ_from_first_run': 0, 'pos_dim_3': 31, 'events_from_snirf_stim': 31}

## Tree (top level + first subject; tree total 192 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-p001
- sub-p002
- sub-p003
- sub-p004
- sub-p005
- sub-p006
- sub-p007
- sub-p008
- sub-p009
- sub-p010
- sub-p011
- sub-p012
- sub-p013
- sub-p014
- sub-p015
- sub-p016
- sub-p017
- sub-p018
- sub-p019
- sub-p020

## dataset_description.json
```
{
  "Name": "Dataset of natural conversations about appearance using fNIRS",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Hu, Yinying"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17605/osf.io/hmvsu",
    "https://doi.org/10.1038/s41597-025-05574-9"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "911207ec88",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17605/osf.io/hmvsu",
      "URL": "https://doi.org/10.17605/OSF.IO/HMVSU"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1038/s41597-025-05574-9)."
}

```
## participants.tsv
```
participant_id
sub-p001
sub-p002
sub-p003
sub-p004
sub-p005
sub-p006
sub-p007
sub-p008
sub-p009
sub-p010
sub-p011
sub-p012
sub-p013
sub-p014
sub-p015
sub-p016
sub-p017
sub-p018
sub-p019
sub-p020
sub-p021
sub-p022
sub-p023
sub-p024
sub-p025
sub-p026
sub-p027
sub-p028
sub-p029
sub-p030
sub-p031

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Dataset of natural conversations about appearance using fNIRS

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Source

- Repository: osf (osf:hmvsu)
- Dataset DOI: https://doi.org/10.17605/osf.io/hmvsu
- URL: https://doi.org/10.17605/OSF.IO/HMVSU
- Creators (repository metadata): Hu, Yinying
- Publication year: 2025
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1038/s41597-025-05574-9 (Dataset of natural conversations about appearance using fNIRS) [paper link (confirmed, repo;reverse;title)]

## Contents of this copy

- Recordings converted: 31 of 31 selected (snirf files in the release); subjects: 31; total duration: 13.868 h.
- fNIRS recording files found by the census, by format: {'snirf': 31, 'nirs': 31, 'nirx': 31}. Only the snirf files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'tif': 62, 'hdr': 31, 'nirs': 31, 'wl1': 31, 'mat': 31, 'roh': 31, 'tri': 31, 'wl2': 31, 'xlsx': 5, 'm': 2}. They stay available from the source repository.
- Task label: conversation = one continuous recording with three 5-minute conversations with a confederate (pre-test talk, fat talk, post-test talk), as described in the paper. The .nirs and NIRx (.wl1/.wl2/.hdr/.tri) copies of the same recordings, the behavioural motion-energy files and the conversation transcripts are not converted.
- Tasks (BIDS task labels): conversation.
- Device (census): NIRx.
- Wavelengths (census, nm): 760; 850.
- Signal type (census): raw CW intensity (Homer .nirs d); raw CW intensity (NIRx .wl1/.wl2); raw CW intensity (SNIRF dataType 1).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 2480}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 31 converted subjects. Only participant_id is given as a column; see the notes below for what the release states about the participants.
- The release has per-participant tables that are not merged into participants.tsv: data/subjective report/demographics.xlsx (age, gender, height, weight, BMI) and questionnaire.xlsx (OBCS, BISS and PANAS scores after each conversation). data/fNIRS data/participant_ID.xlsx links participant numbers to recording folders.
- BIDS label sub-pNNN corresponds to participant NNN in those release tables.
- Census value, population: Healthy (source: paper (gold)).

## Conversion

- SNIRF files were copied object by object (signals, time, probe, stimuli and auxiliary groups unchanged). Only /nirs/metaDataTags was rewritten: SubjectID set to the BIDS label, MeasurementDate reduced to year-month-01 (or set to unknown when the tag held no date), and tags outside a technical allow-list (units, manufacturer, model, software version, measurement time of day) dropped.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 31 of 31 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.

## Optode positions

- Positions stored in the source files were kept as they are (dimensions seen: [3]). Coordinate frame: Optode positions as stored in the source SNIRF probe (3-D, mm), not transformed. They are identical in all recordings, and the paper states that channels were placed on the cortex with a virtual registration method, so they are template positions, not individual digitisations. The source does not name the coordinate frame.
- Census position class: (a) MNI / template 3D.

## Events

- 331 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- In 28 of 31 recordings every marker has code 255; three recordings use codes 1, 2, 4 and 8. Durations (10 s) are the value stored in the SNIRF stim data, not the conversation length. The paper (Data Records) states that the .tri rows 1-2, 4-5 and 7-8 mark the start and end of the pre-test talk, fat talk and post-test talk (5 minutes each); recordings with 10 or 11 markers contain additional markers, so check the marker spacing before applying that row rule.
- Condition labels found by the census: 255; 1; 2; 4; 8.


```
## sample sub-p001/nirs/sub-p001_task-conversation_nirs.json
```
{
  "TaskName": "conversation",
  "SamplingFrequency": 7.62939,
  "NIRSChannelCount": 80,
  "NIRSSourceOptodeCount": 16,
  "NIRSDetectorOptodeCount": 16,
  "RecordingDuration": 1527.64,
  "RecordingType": "continuous",
  "Manufacturer": "NIRx Medizintechnik GmbH"
}

```
## sample sub-p001/nirs/sub-p001_task-conversation_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 760	NIRSCWAMPLITUDE	S1	D1	760.0	n/a	good
S1_D3 760	NIRSCWAMPLITUDE	S1	D3	760.0	n/a	good
S2_D1 760	NIRSCWAMPLITUDE	S2	D1	760.0	n/a	good
S2_D2 760	NIRSCWAMPLITUDE	S2	D2	760.0	n/a	good
S2_D3 760	NIRSCWAMPLITUDE	S2	D3	760.0	n/a	good
S3_D3 760	NIRSCWAMPLITUDE	S3	D3	760.0	n/a	good
S3_D4 760	NIRSCWAMPLITUDE	S3	D4	760.0	n/a	good
S4_D2 760	NIRSCWAMPLITUDE	S4	D2	760.0	n/a	good
S4_D3 760	NIRSCWAMPLITUDE	S4	D3	760.0	n/a	good
S4_D5 760	NIRSCWAMPLITUDE	S4	D5	760.0	n/a	good
S5_D3 760	NIRSCWAMPLITUDE	S5	D3	760.0	n/a	good
S5_D4 760	NIRSCWAMPLITUDE	S5	D4	760.0	n/a	good
S5_D5 760	NIRSCWAMPLITUDE	S5	D5	760.0	n/a	good
S6_D6 760	NIRSCWAMPLITUDE	S6	D6	760.0	n/a	good
S6_D7 760	NIRSCWAMPLITUDE	S6	D7	760.0	n/a	good
S6_D8 760	NIRSCWAMPLITUDE	S6	D8	760.0	n/a	good
S7_D6 760	NIRSCWAMPLITUDE	S7	D6	760.0	n/a	good
S7_D8 760	NIRSCWAMPLITUDE	S7	D8	760.0	n/a	good
S8_D7 760	NIRSCWAMPLITUDE	S8	D7	760.0	n/a	good
S8_D8 760	NIRSCWAMPLITUDE	S8	D8	760.0	n/a	good
S9_D9 760	NIRSCWAMPLITUDE	S9	D9	760.0	n/a	good
S9_D11 760	NIRSCWAMPLITUDE	S9	D11	760.0	n/a	good
S10_D9 760	NIRSCWAMPLITUDE	S10	D9	760.0	n/a	good
S10_D10 760	NIRSCWAMPLITUDE	S10	D10	760.0	n/a	good
S10_D11 760	NIRSCWAMPLITUDE	S10	D11	760.0	n/a	good
S11_D11 760	NIRSCWAMPLITUDE	S11	D11	760.0	n/a	good
S11_D12 760	NIRSCWAMPLITUDE	S11	D12	760.0	n/a	good
S12_D10 760	NIRSCWAMPLITUDE	S12	D10	760.0	n/a	good
S12_D11 760	NIRSCWAMPLITUDE	S12	D11	760.0	n/a	good
S12_D13 760	NIRSCWAMPLITUDE	S12	D13	760.0	n/a	good

```
## sample sub-p001/nirs/sub-p001_task-conversation_events.tsv
```
onset	duration	trial_type	value
219.349888	10.0	2	1.0
522.9767253	10.0	1	1.0
626.1069653	10.0	4	1.0
688.4539733	10.0	1	1.0
988.4691413	10.0	2	1.0
1077.037056	10.0	1	1.0
1138.867285	10.0	8	1.0
1438.889451	10.0	1	1.0

```
## sample sub-p001/nirs/sub-p001_optodes.tsv
```
name	type	x	y	z
S1	source	-54.498	68.788	-18.293
S2	source	-35.609	78.819	16.092
S3	source	-70.55	42.879	-19.263
S4	source	-51.83	55.753	37.164
S5	source	-77.435	19.001	18.879
S6	source	-69.286	-48.011	65.668
S7	source	-70.586	-78.617	25.663
S8	source	-32.687	-83.015	77.385
S9	source	54.021	69.084	-17.587
S10	source	35.272	78.97	16.408
S11	source	70.103	43.768	-18.472
S12	source	51.167	56.349	37.498
S13	source	76.997	20.379	19.465
S14	source	69.044	-46.885	66.427
S15	source	71.064	-77.654	26.372
S16	source	32.417	-82.593	77.94
D1	detector	-29.23	85.182	-14.189
D2	detector	-12.859	74.475	48.143
D3	detector	-64.987	49.59	10.244
D4	detector	-79.225	13.769	-18.19
D5	detector	-63.1	23.879	52.682
D6	detector	-82.542	-47.309	27.8
D7	detector	-39.429	-48.345	92.764
D8	detector	-57.976	-81.286	56.214
D9	detector	29.184	85.158	-13.797
D10	detector	12.485	74.553	48.159
D11	detector	64.38	50.37	10.803
D12	detector	78.937	15.204	-17.416
D13	detector	62.315	24.986	53.08
D14	detector	82.818	-45.959	28.546
D15	detector	38.78	-47.709	93.218
D16	detector	58.143	-80.514	56.992

```
## sample sub-p001/nirs/sub-p001_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "mm",
  "NIRSCoordinateSystemDescription": "Optode positions as stored in the source SNIRF probe (3-D, mm), not transformed. They are identical in all recordings, and the paper states that channels were placed on the cortex with a virtual registration method, so they are template positions, not individual digitisations. The source does not name the coordinate frame."
}

```
