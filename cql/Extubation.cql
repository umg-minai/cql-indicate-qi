// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Extubation, version 1.1.0 (4 direct entries) [modified 2026-11-14]

// Do not edit

library "Extubation"

include IndicateQiElements called E

code "Extubation of trachea (SNOMED)":                         '4148972' from E.OMOPSV
code "Inadvertent tracheal extubation (SNOMED)":               '4231838' from E.OMOPSV
code "Removal of endotracheal tube (SNOMED)":                  '4150627' from E.OMOPSV
code "Removal of tracheostomy tube (SNOMED)":                  '4012607' from E.OMOPSV
code "Ventilating tube removal by another physician (SNOMED)": '4195943' from E.OMOPSV

concept "Extubation (Observation)": {
  "Inadvertent tracheal extubation (SNOMED)"
}

concept "Extubation (Procedure)": {
  "Extubation of trachea (SNOMED)",
  "Removal of endotracheal tube (SNOMED)",
  "Removal of tracheostomy tube (SNOMED)",
  "Ventilating tube removal by another physician (SNOMED)"
}
