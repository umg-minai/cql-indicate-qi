// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Applied Positive End-Expiratory Pressure (PEEP), version 1.4.0 (5 direct entries) [modified 2026-11-15]

// Do not edit

library "AppliedPositiveEndExpiratoryPressurePEEP"

include IndicateQiElements called E

code "Extrinsic PEEP Respiratory system (LOINC)":                   '42528515' from E.OMOPSV
code "PEEP Respiratory system (LOINC)":                             '3016226' from E.OMOPSV
code "PEEP Respiratory system --on ventilator (LOINC)":             '21490855' from E.OMOPSV
code "Positive end expiratory pressure setting Ventilator (LOINC)": '3022875' from E.OMOPSV

concept "Applied Positive End-Expiratory Pressure (PEEP)": {
  "Extrinsic PEEP Respiratory system (LOINC)",
  "PEEP Respiratory system (LOINC)",
  "PEEP Respiratory system --on ventilator (LOINC)",
  "Positive end expiratory pressure setting Ventilator (LOINC)"
}
