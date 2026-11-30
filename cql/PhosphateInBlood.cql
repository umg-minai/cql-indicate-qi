// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Phosphate in blood, version 1.1.0 (2 direct entries) [modified 2026-11-15]

// Do not edit

library "PhosphateInBlood"

include IndicateQiElements called E

code "Phosphate [Mass/volume] in Blood (LOINC)":            '3024232' from E.OMOPSV
code "Phosphate [Mass/volume] in Serum or Plasma (LOINC)":  '3011904' from E.OMOPSV
code "Phosphate [Moles/volume] in Blood (LOINC)":           '3018913' from E.OMOPSV
code "Phosphate [Moles/volume] in Serum or Plasma (LOINC)": '3003458' from E.OMOPSV

concept "Phosphate in blood": {
  "Phosphate [Mass/volume] in Blood (LOINC)",
  "Phosphate [Mass/volume] in Serum or Plasma (LOINC)",
  "Phosphate [Moles/volume] in Blood (LOINC)",
  "Phosphate [Moles/volume] in Serum or Plasma (LOINC)"
}
