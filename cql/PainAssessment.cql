// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Behavioral Pain Scale (BPS), version 1.0.2 (1 direct entries) [modified 2026-05-27]
// * Numeric Pain Rating Scale, version 1.1.3 (1 direct entries) [modified 2026-06-10]
// * Visual analog pain scale, version 1.1.3 (1 direct entries) [modified 2026-06-10]

// Do not edit

library "PainAssessment"

include IndicateQiBase called B

code "Behavioral Pain Scale (BPS) (INDICATE)": '2100000007' from B.OMOPSV
code "Numeric Pain Rating Scale (SNOMED)":     '37151627' from B.OMOPSV
code "Visual analog pain scale (SNOMED)":      '4165600' from B.OMOPSV

concept "Pain assessment": {
  "Behavioral Pain Scale (BPS) (INDICATE)",
  "Numeric Pain Rating Scale (SNOMED)",
  "Visual analog pain scale (SNOMED)"
}
