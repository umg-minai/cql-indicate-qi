// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Energy intake per 24 hours, version 1.2.0 (4 direct entries) [modified 2026-11-14]

// Do not edit

library "EnergyIntakePer24Hours"

include IndicateQiBase called B

code "Calorie intake 24 hour (LOINC)":           '46234687' from B.OMOPSV
code "Calorie intake 24 hour Estimated (LOINC)": '46235231' from B.OMOPSV
code "Calorie intake 24 hour Measured (LOINC)":  '21493096' from B.OMOPSV
code "Calorie intake total 24 hour (LOINC)":     '3026267' from B.OMOPSV

concept "Energy intake per 24 hours": {
  "Calorie intake 24 hour (LOINC)",
  "Calorie intake 24 hour Estimated (LOINC)",
  "Calorie intake 24 hour Measured (LOINC)",
  "Calorie intake total 24 hour (LOINC)"
}
