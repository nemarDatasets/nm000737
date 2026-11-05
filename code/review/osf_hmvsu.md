VERDICT: FIX

# QA review: osf_hmvsu (fat-talk conversations, NIRx SNIRF near-native copy, snapshot 4efc8a880f, cfg none)

## Summary
Signals are correct: 31/31 SNIRF copied object by object, exact round trip against the separately read source, 331/331
events, 31 subjects (= paper "Thirty-one female participants"), 13.868 h (= paper). Subject pseudonymisation is needed
and works: source folders are recording-date codes, replaced by p001-p031, and the SNIRF MeasurementDate is year-month-01.
The metadata is the problem. The README says the release has no per-subject demographic table, but the release has
`data/subjective report/demographics.xlsx`. The events are unlabelled in 28/31 files, and the task label is unknown.

## Findings

### P1
1. **README "Participants" (dataset_text participants block) states something false; participants.tsv leaves out available data.**
   The README says "The release has no per-subject demographic table". The download has `data/subjective report/demographics.xlsx`
   (31 rows: participant, age (years), gender, height (cm), weight (kg), BMI), `questionnaire.xlsx` (per-participant OBCS/BISS/PANAS
   scores for pre/fat/post) and `data/fNIRS data/participant_ID.xlsx` (participant number -> recording folder). The paper's
   Data Records section describes the same tables. Checked: for all 31 subjects, BIDS label pNNN = participant NNN of
   participant_ID.xlsx (0 mismatches against conv/subject_map.tsv).
   Fix now (config): `participants_note` replaces the false statement with what the release holds and gives the
   label correspondence, as below. Full fix: NEEDS_CODE, because `participants_csv` (convert.py:649-672) reads text CSV/TSV only
   and matches on raw source codes (the date folder names), not on the participant number.

### P2
2. **Events: trial_type is uninformative in 28/31 recordings, and the README does not explain the markers.**
   In 28 files every marker is `255` (307 rows); only 3 files use 1/2/4/8. Marker counts are 8 (3 files), 10 (1) and 11 (27). All durations are 10.0
   (the SNIRF stim value), while each conversation lasted 5 minutes (paper). The paper says the .tri rows 1-2, 4-5 and 7-8 are
   the start/end of the pre-test talk, fat talk and post-test talk. That rule fits the 8-marker files (e.g. sub-p001: start/end pairs
   ~300 s apart at rows 1-2, 4-5, 7-8), but files with 10 or 11 markers have extra markers, so the row rule cannot be applied
   to them unchecked. The conversion is faithful to the source; users need this explanation. Fix (config): `events_note`
   as below. Optional NEEDS_CODE: a reviewed per-file condition mapping.
3. **Task label `unknown` (convert.py:423) although the paradigm is documented.** One continuous recording per participant
   holds three 5-minute conversations with a confederate (pre-test, fat talk, post-test; paper Procedures). Fix (config):
   `"task": "conversation"`, plus a `not_converted_note` that explains the label.

### P3
4. **coordsystem description (bids_writer/convert default) could say the positions are a template.** The 3-D optode positions are
   the same in every run (aggregate `optodes_differ_from_first_run: 0`), `digpts.txt` is byte-identical across folders (checked
   two), and the paper says channels were aligned to the cortex by "the virtual registration method". Keep
   `NIRSCoordinateSystem: Other` (the release does not state the frame of the numbers). Fix (config): `coord_description` as below.
5. **README repeats the paper text.** The "mean age" and "sex split" bullets quote the same abstract sentence as the
   participants bullet. NEEDS_CODE: drop paper quotes that repeat an earlier bullet.
6. **dataset_description Authors has one entry** (validator TOO_FEW_AUTHORS), taken from the OSF creator metadata. The paper
   lists more authors (equal contribution: Yinying Hu, Yuqi Liu). Fix only if the OSF project lists more contributors
   (`authors` key); not verified here.

## Checks performed
- Packet, gate_report, conversion_report, STATE (commit 4efc8a880f, cfg none), subject_map.tsv; census row (participants 31 from paper,
  position class a_mni from MNI-like template evidence, mirror osf:n5szb) and the measure3 record (snirf/nirs/nirx x31, xlsx 5, txt 310).
- Download tree: fNIRS data (31 date-coded folders, each .snirf/.nirs/.wl1/.wl2/.tri/.hdr/probeInfo/digpts/description json),
  subjective report (2 xlsx), behavioral data, conversation data (transcripts), analysis code/check images.
- Compared .tri trigger values with the SNIRF-derived events (file with 1/2/4/8 codes and file with all-255 codes); counted events per file.
- Read the paper full text (Europe PMC PMC12381086, read-only) for participants, procedure, .tri row semantics, Data Records, registration.
- Privacy: no date other than year-month-01 in the output SNIRF (byte scan of sub-p001, sub-p025); MeasurementTime (time of day) kept by
  the allow-list. The source description.json holds a subject field and is not converted. The privacy gate's date regexes cover the
  date-coded folder names even though tokens_checked = 0. Events and sidecars hold no free text.
- dataset_description: Name, CC-BY-4.0 (SPDX), ReferencesAndLinks incl. paper DOI, GeneratedBy, SourceDatasets OK.
- optodes.tsv/coordsystem: positions as stored, mm, frame Other; no invented coordinates.

## Not covered
- SNIRF internals beyond byte scans (no h5py in this pod); the stim duration value 10.0 was taken as the source value per the converter round trip.
- OSF contributor list (finding 6); content of the conversation transcripts and the questionnaire values (not deposited).

## PROPOSED_CONFIG
```json
{
 "task": "conversation",
 "subjects_expected": 31,
 "subjects_evidence": "31 recording folders; participant_ID.xlsx lists participants 1-31; paper: 'Thirty-one female participants'",
 "participants_note": [
  "The release has per-participant tables that are not merged into participants.tsv: data/subjective report/demographics.xlsx (age, gender, height, weight, BMI) and questionnaire.xlsx (OBCS, BISS and PANAS scores after each conversation). data/fNIRS data/participant_ID.xlsx links participant numbers to recording folders.",
  "BIDS label sub-pNNN corresponds to participant NNN in those release tables."
 ],
 "events_note": "In 28 of 31 recordings every marker has code 255; three recordings use codes 1, 2, 4 and 8. Durations (10 s) are the value stored in the SNIRF stim data, not the conversation length. The paper (Data Records) states that the .tri rows 1-2, 4-5 and 7-8 mark the start and end of the pre-test talk, fat talk and post-test talk (5 minutes each); recordings with 10 or 11 markers contain additional markers, so check the marker spacing before applying that row rule.",
 "not_converted_note": "Task label: conversation = one continuous recording with three 5-minute conversations with a confederate (pre-test talk, fat talk, post-test talk), as described in the paper. The .nirs and NIRx (.wl1/.wl2/.hdr/.tri) copies of the same recordings, the behavioural motion-energy files and the conversation transcripts are not converted.",
 "coord_description": "Optode positions as stored in the source SNIRF probe (3-D, mm), not transformed. They are identical in all recordings, and the paper states that channels were placed on the cortex with a virtual registration method, so they are template positions, not individual digitisations. The source does not name the coordinate frame.",
 "coord_system": "Other"
}
```

## NEEDS_CODE
- convert.py:649-672 `participants_csv`: accept .xlsx, and allow the key to be matched through a mapping table (participant_ID.xlsx: participant -> folder), or through a config `id_to_label` map, so demographics.xlsx can populate participants.tsv (age, sex, height, weight, BMI).
- dataset_text.py participants block: never print "The release has no per-subject demographic table" when the census inventory lists xlsx/csv files whose names match demographic|participant|subject; print "not checked" instead.
- dataset_text.py: drop paper-text bullets that repeat an earlier quote.
