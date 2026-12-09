// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Fraction of inspired oxygen (FiO2), version 1.1.1 (6 direct entries) [modified 2026-11-15]

// Do not edit

library "FractionOfInspiredOxygenFiO2"

include IndicateQiBase called B

code "Inhaled oxygen concentration (LOINC)":                                          '3020716' from B.OMOPSV
code "Inspired oxygen concentration (SNOMED)":                                        '4353936' from B.OMOPSV
code "Oxygen/Gas total [Pure volume fraction] Inhaled gas (LOINC)":                   '42869590' from B.OMOPSV
code "Oxygen/Inspired gas Respiratory system --on ventilator (LOINC)":                '3026238' from B.OMOPSV
code "Oxygen/Inspired gas Respiratory system by O2 Analyzer --on ventilator (LOINC)": '3025408' from B.OMOPSV
code "Oxygen/Total gas setting [Volume Fraction] Ventilator (LOINC)":                 '3024882' from B.OMOPSV

concept "Fraction of inspired oxygen (FiO2)": {
  "Inhaled oxygen concentration (LOINC)",
  "Inspired oxygen concentration (SNOMED)",
  "Oxygen/Gas total [Pure volume fraction] Inhaled gas (LOINC)",
  "Oxygen/Inspired gas Respiratory system --on ventilator (LOINC)",
  "Oxygen/Inspired gas Respiratory system by O2 Analyzer --on ventilator (LOINC)",
  "Oxygen/Total gas setting [Volume Fraction] Ventilator (LOINC)"
}
