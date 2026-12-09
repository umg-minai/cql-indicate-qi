// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Phosphate in blood, version 1.1.0 (2 direct entries) [modified 2026-11-15]

// Do not edit

library "PhosphateInBlood"

include IndicateQiBase called B

code "Phosphate | Blood | Chemistry - non-challenge (LOINC)":           '37064066' from B."OMOPSV Hierarchy"
code "Phosphate | Serum or Plasma | Chemistry - non-challenge (LOINC)": '37062662' from B."OMOPSV Hierarchy"

concept "Phosphate in blood": {
  "Phosphate | Blood | Chemistry - non-challenge (LOINC)",
  "Phosphate | Serum or Plasma | Chemistry - non-challenge (LOINC)"
}
