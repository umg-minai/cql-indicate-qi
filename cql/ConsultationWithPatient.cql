// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Consultation with patient, version 1.2.0 (3 direct entries) [modified 2026-11-14]

// Do not edit

library "ConsultationWithPatient"

include IndicateQiElements called E

code "Consultation with patient (SNOMED)":              '37164964' from E.OMOPSV
code "Discussion about care plan with family (SNOMED)": '4247376' from E.OMOPSV
code "Face to face consultation with patient (SNOMED)": '37168078' from E.OMOPSV
code "New patient consultation (SNOMED)":               '4089048' from E.OMOPSV

concept "Consultation with patient": {
  "Consultation with patient (SNOMED)",
  "Discussion about care plan with family (SNOMED)",
  "Face to face consultation with patient (SNOMED)",
  "New patient consultation (SNOMED)"
}
