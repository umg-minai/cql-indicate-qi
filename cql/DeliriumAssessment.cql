// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * 3-minute Diagnostic Interview for CAM-defined Delirium (3D-CAM), version 1.0.2 (1 direct entries) [modified 2026-05-27]
// * 4 A's Test for Delirium Screening, version 1.1.3 (1 direct entries) [modified 2026-06-10]
// * Confusion Assessment Method for the Intensive Care Unit (CAM-ICU), version 1.0.2 (1 direct entries) [modified 2026-05-27]
// * Delirium Detection Score (DDS), version 1.0.2 (1 direct entries) [modified 2026-05-27]
// * Delirium Observation Screening (DOS) Scale, version 1.0.2 (1 direct entries) [modified 2026-05-27]
// * Delirium Rating Scale-revised-98 (DRS-R-98), version 1.0.2 (1 direct entries) [modified 2026-05-27]
// * Intensive Care Delirium Screening Checklist (ICDSC), version 1.1.3 (1 direct entries) [modified 2026-06-10]
// * Nursing Delirium Screening Scale (Nu-DESC), version 1.0.2 (1 direct entries) [modified 2026-05-27]

// Do not edit

library "DeliriumAssessment"

include IndicateQiBase called B

code "3-minute Diagnostic Interview for CAM-defined Delirium (3D-CAM) (INDICATE)":   '2100000000' from B.OMOPSV
code "4AT - 4 A's Test (SNOMED)":                                                    '3662219' from B.OMOPSV
code "Confusion Assessment Method for the Intensive Care Unit (CAM-ICU) (INDICATE)": '2100000001' from B.OMOPSV
code "Delirium Detection Score (DDS) (INDICATE)":                                    '2100000002' from B.OMOPSV
code "Delirium Observation Screening (DOS) scale (INDICATE)":                        '2100000004' from B.OMOPSV
code "Delirium Rating Scale-revised-98 (DRS-R-98) (INDICATE)":                       '2100000006' from B.OMOPSV
code "Intensive Care Delirium Screening Checklist (SNOMED)":                         '1447893' from B.OMOPSV
code "Nursing Delirium Screening Scale (Nu-DESC) (INDICATE)":                        '2100000005' from B.OMOPSV

concept "Delirium assessment": {
  "3-minute Diagnostic Interview for CAM-defined Delirium (3D-CAM) (INDICATE)",
  "4AT - 4 A's Test (SNOMED)",
  "Confusion Assessment Method for the Intensive Care Unit (CAM-ICU) (INDICATE)",
  "Delirium Detection Score (DDS) (INDICATE)",
  "Delirium Observation Screening (DOS) scale (INDICATE)",
  "Delirium Rating Scale-revised-98 (DRS-R-98) (INDICATE)",
  "Intensive Care Delirium Screening Checklist (SNOMED)",
  "Nursing Delirium Screening Scale (Nu-DESC) (INDICATE)"
}
