// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Energy intake per hour, version 1.0.0 (1 direct entries) [modified 2026-12-15]

// Do not edit

library "EnergyIntakePerHour"

include IndicateQiBase called B

code "Calorie intake total 1 hour (LOINC)": '3006227' from B.OMOPSV

concept "Energy intake per hour": {
  "Calorie intake total 1 hour (LOINC)"
}
