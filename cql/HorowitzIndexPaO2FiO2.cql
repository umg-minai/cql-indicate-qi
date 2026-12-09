// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Horowitz index (PaO2/FiO2), version 1.0.1 (10 direct entries) [modified 2026-08-14]

// Do not edit

library "HorowitzIndexPaO2FiO2"

include IndicateQiBase called B

code "Horowitz index adjusted to patients actual temperature in Arterial blood (LOINC)": '3029268' from B.OMOPSV
code "Horowitz index in Arterial blood (LOINC)":                                         '3029943' from B.OMOPSV

concept "Horowitz index (PaO2/FiO2)": {
  "Horowitz index adjusted to patients actual temperature in Arterial blood (LOINC)",
  "Horowitz index in Arterial blood (LOINC)"
}
