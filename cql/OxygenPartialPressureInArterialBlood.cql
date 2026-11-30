// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Oxygen partial pressure in arterial blood, version 1.2.0 (2 direct entries) [modified 2026-05-27]

// Do not edit

library "OxygenPartialPressureInArterialBlood"

using OMOP version 'v5.4'

include OMOPHelpers
include IndicateQiElements called E

code "Oxygen [Partial pressure] adjusted to patient's actual temperature in Arterial blood (LOINC)": '3022803' from E.OMOPSV
code "Oxygen [Partial pressure] in Arterial blood (LOINC)":                                          '3027801' from E.OMOPSV

concept "Oxygen partial pressure in arterial blood": {
  "Oxygen [Partial pressure] adjusted to patient's actual temperature in Arterial blood (LOINC)",
  "Oxygen [Partial pressure] in Arterial blood (LOINC)"
}

define function "Oxygen partial pressure in arterial blood Priority"(omopConcept OMOP.Concept):
  // Preference order of the concepts, from config.yaml: a concept with a lower number is preferred
  // over a concept with a higher number. Other concepts have no priority (null).
  (1) _
    let systemCode: convert omopConcept to System.Code
      return case systemCode
               when "Oxygen [Partial pressure] in Arterial blood (LOINC)"                                          then 1
               when "Oxygen [Partial pressure] adjusted to patient's actual temperature in Arterial blood (LOINC)" then 2
               else                                                                                                     null
             end
