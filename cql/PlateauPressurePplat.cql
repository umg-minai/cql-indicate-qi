// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Plateau pressure (Pplat), version 1.2.1 (5 direct entries) [modified 2026-11-15]

// Do not edit

library "PlateauPressurePplat"

include IndicateQiElements called E

code "Airway plateau pressure (SNOMED)":                                                            '44782825' from E.OMOPSV
code "Airway pressure --at zero inspiratory flow on ventilator (LOINC)":                            '3006369' from E.OMOPSV
code "Airway pressure by Airway pressure monitor --at zero inspiratory flow on ventilator (LOINC)": '3012810' from E.OMOPSV
code "Dynamic plateau pressure (LOINC)":                                                            '21490565' from E.OMOPSV
code "Pressure.plateau Respiratory system airway (LOINC)":                                          '36304439' from E.OMOPSV
code "Pressure.plateau Respiratory system airway --on ventilator (LOINC)":                          '36303946' from E.OMOPSV

concept "Plateau pressure (Pplat)": {
  "Airway plateau pressure (SNOMED)",
  "Airway pressure --at zero inspiratory flow on ventilator (LOINC)",
  "Airway pressure by Airway pressure monitor --at zero inspiratory flow on ventilator (LOINC)",
  "Dynamic plateau pressure (LOINC)",
  "Pressure.plateau Respiratory system airway (LOINC)",
  "Pressure.plateau Respiratory system airway --on ventilator (LOINC)"
}
