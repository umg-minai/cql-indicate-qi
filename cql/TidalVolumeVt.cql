// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Tidal volume (Vt), version 1.1.1 (22 direct entries) [modified 2026-11-14]

// Do not edit

library "TidalVolumeVt"

using OMOP version 'v5.4'

include OMOPHelpers
include IndicateQiBase called B

code "Expiratory tidal volume (SNOMED)":                                                                                         '44782827' from B.OMOPSV
code "Inspiratory tidal volume (SNOMED)":                                                                                        '44782826' from B.OMOPSV
code "Mandatory tidal volume (SNOMED)":                                                                                          '4353946' from B.OMOPSV
code "Spontaneous tidal volume (SNOMED)":                                                                                        '4108448' from B.OMOPSV
code "Tidal volume (SNOMED)":                                                                                                    '4029625' from B.OMOPSV
code "Tidal volume expired Respiratory system airway (LOINC)":                                                                   '21490752' from B.OMOPSV
code "Tidal volume expired Respiratory system airway --on ventilator (LOINC)":                                                   '21490789' from B.OMOPSV
code "Tidal volume expired spontaneous corrected for compressible gas volume Respiratory system airway --on ventilator (LOINC)": '3011767' from B.OMOPSV
code "Tidal volume expired spontaneous uncorrected for compressible gas volume setting Ventilator (LOINC)":                      '3020572' from B.OMOPSV
code "Tidal volume expired spontaneous+mechanical corrected for compressible gas volume --on ventilator (LOINC)":                '3009097' from B.OMOPSV
code "Tidal volume expired spontaneous+mechanical Respiratory system airway --on ventilator (LOINC)":                            '3015016' from B.OMOPSV
code "Tidal volume inspired spontaneous+mechanical --on ventilator (LOINC)":                                                     '3033780' from B.OMOPSV
code "Tidal volume inspired spontaneous+mechanical corrected for compressible gas volume --on ventilator (LOINC)":               '3021470' from B.OMOPSV
code "Tidal volume inspired spontaneous+mechanical Measured --on ventilator (LOINC)":                                            '3016166' from B.OMOPSV
code "Tidal volume setting Ventilator (LOINC)":                                                                                  '3012410' from B.OMOPSV
code "Tidal volume sigh spontaneous+mechanical --on ventilator (LOINC)":                                                         '3008805' from B.OMOPSV
code "Tidal volume Ventilator --on ventilator (LOINC)":                                                                          '21490854' from B.OMOPSV
code "Tidal volume.inspired (LOINC)":                                                                                            '36303816' from B.OMOPSV
code "Tidal volume.spontaneous --on ventilator (LOINC)":                                                                         '3017594' from B.OMOPSV
code "Tidal volume.spontaneous+mechanical --on ventilator (LOINC)":                                                              '3004732' from B.OMOPSV
code "Tidal volume.spontaneous+mechanical corrected for compressible gas volume --on ventilator (LOINC)":                        '3007828' from B.OMOPSV
code "Tidal volume.spontaneous+mechanical uncorrected for compressible gas volume --on ventilator (LOINC)":                      '3017707' from B.OMOPSV

concept "Tidal volume (Vt)": {
  "Expiratory tidal volume (SNOMED)",
  "Inspiratory tidal volume (SNOMED)",
  "Mandatory tidal volume (SNOMED)",
  "Spontaneous tidal volume (SNOMED)",
  "Tidal volume (SNOMED)",
  "Tidal volume expired Respiratory system airway (LOINC)",
  "Tidal volume expired Respiratory system airway --on ventilator (LOINC)",
  "Tidal volume expired spontaneous corrected for compressible gas volume Respiratory system airway --on ventilator (LOINC)",
  "Tidal volume expired spontaneous uncorrected for compressible gas volume setting Ventilator (LOINC)",
  "Tidal volume expired spontaneous+mechanical corrected for compressible gas volume --on ventilator (LOINC)",
  "Tidal volume expired spontaneous+mechanical Respiratory system airway --on ventilator (LOINC)",
  "Tidal volume inspired spontaneous+mechanical --on ventilator (LOINC)",
  "Tidal volume inspired spontaneous+mechanical corrected for compressible gas volume --on ventilator (LOINC)",
  "Tidal volume inspired spontaneous+mechanical Measured --on ventilator (LOINC)",
  "Tidal volume setting Ventilator (LOINC)",
  "Tidal volume sigh spontaneous+mechanical --on ventilator (LOINC)",
  "Tidal volume Ventilator --on ventilator (LOINC)",
  "Tidal volume.inspired (LOINC)",
  "Tidal volume.spontaneous --on ventilator (LOINC)",
  "Tidal volume.spontaneous+mechanical --on ventilator (LOINC)",
  "Tidal volume.spontaneous+mechanical corrected for compressible gas volume --on ventilator (LOINC)",
  "Tidal volume.spontaneous+mechanical uncorrected for compressible gas volume --on ventilator (LOINC)"
}

define function "Tidal volume (Vt) Priority"(omopConcept OMOP.Concept):
  // Preference order of the concepts, from config.yaml: a concept with a lower number is preferred
  // over a concept with a higher number. Other concepts have no priority (null).
  (1) _
    let systemCode: convert omopConcept to System.Code
      return case systemCode
               when "Inspiratory tidal volume (SNOMED)"       then 1
               when "Spontaneous tidal volume (SNOMED)"       then 2
               when "Tidal volume setting Ventilator (LOINC)" then 3
               when "Tidal volume (SNOMED)"                   then 4
               else                                                null
             end
