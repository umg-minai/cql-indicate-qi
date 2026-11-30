// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Applied Positive End-Expiratory Pressure (PEEP), version 1.4.0 (5 direct entries) [modified 2026-11-15]
// * Total Positive End-Expiratory Pressure (Total PEEP), version 1.0.0 (2 direct entries) [modified 2026-11-15]

// Do not edit

library "PEEPConcept"

using OMOP version 'v5.4'

include OMOPHelpers
include IndicateQiElements called E

code "Extrinsic PEEP Respiratory system (LOINC)":                   '42528515' from E.OMOPSV
code "PEEP Respiratory system (LOINC)":                             '3016226' from E.OMOPSV
code "PEEP Respiratory system --on ventilator (LOINC)":             '21490855' from E.OMOPSV
code "Positive end expiratory pressure setting Ventilator (LOINC)": '3022875' from E.OMOPSV
code "Total PEEP Respiratory system (LOINC)":                       '42527140' from E.OMOPSV

concept "PEEP Concept": {
  "Extrinsic PEEP Respiratory system (LOINC)",
  "PEEP Respiratory system (LOINC)",
  "PEEP Respiratory system --on ventilator (LOINC)",
  "Positive end expiratory pressure setting Ventilator (LOINC)",
  "Total PEEP Respiratory system (LOINC)"
}

define function "PEEP Concept Priority"(omopConcept OMOP.Concept):
  // Preference order of the concepts, from config.yaml: a concept with a lower number is preferred
  // over a concept with a higher number. Other concepts have no priority (null).
  (1) _
    let systemCode: convert omopConcept to System.Code
      return case systemCode
               when "Total PEEP Respiratory system (LOINC)"                       then 1
               when "Extrinsic PEEP Respiratory system (LOINC)"                   then 2
               when "PEEP Respiratory system (LOINC)"                             then 3
               when "PEEP Respiratory system --on ventilator (LOINC)"             then 4
               when "Positive end expiratory pressure setting Ventilator (LOINC)" then 5
               else                                                                    null
             end
