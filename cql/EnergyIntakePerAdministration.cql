// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Energy intake per administration, version 1.0.0 (1 direct entries) [modified 2026-12-15]

// Do not edit

library "EnergyIntakePerAdministration"

include IndicateQiBase called B

code "Calorie intake total (LOINC)": '3007882' from B.OMOPSV

concept "Energy intake per administration": {
  "Calorie intake total (LOINC)"
}
