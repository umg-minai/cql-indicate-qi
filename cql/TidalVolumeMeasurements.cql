// This file has been generated automatically from
// commit ed47895b904941be91a0e959eb4a58af9bb763cc of
// https://github.com/indicate-eu/data-dictionary
// Concept set(s)
// * Tidal volume (Vt) (22 direct entries) [modified 2026-08-14]

// Do not edit

library "TidalVolumeMeasurements"

include IndicateQiBase called B

code "Expiratory tidal volume":                                                                                          '44782827' from B.OMOPSV
code "Inspiratory tidal volume":                                                                                         '44782826' from B.OMOPSV
code "Mandatory tidal volume":                                                                                           '4353946' from B.OMOPSV
code "Spontaneous tidal volume":                                                                                         '4108448' from B.OMOPSV
code "Tidal volume":                                                                                                     '4029625' from B.OMOPSV
code "Tidal volume expired Respiratory system airway":                                                                   '21490752' from B.OMOPSV
code "Tidal volume expired Respiratory system airway --on ventilator":                                                   '21490789' from B.OMOPSV
code "Tidal volume expired spontaneous corrected for compressible gas volume Respiratory system airway --on ventilator": '3011767' from B.OMOPSV
code "Tidal volume expired spontaneous uncorrected for compressible gas volume setting Ventilator":                      '3020572' from B.OMOPSV
code "Tidal volume expired spontaneous+mechanical corrected for compressible gas volume --on ventilator":                '3009097' from B.OMOPSV
code "Tidal volume expired spontaneous+mechanical Respiratory system airway --on ventilator":                            '3015016' from B.OMOPSV
code "Tidal volume inspired spontaneous+mechanical --on ventilator":                                                     '3033780' from B.OMOPSV
code "Tidal volume inspired spontaneous+mechanical corrected for compressible gas volume --on ventilator":               '3021470' from B.OMOPSV
code "Tidal volume inspired spontaneous+mechanical Measured --on ventilator":                                            '3016166' from B.OMOPSV
code "Tidal volume setting Ventilator":                                                                                  '3012410' from B.OMOPSV
code "Tidal volume sigh spontaneous+mechanical --on ventilator":                                                         '3008805' from B.OMOPSV
code "Tidal volume Ventilator --on ventilator":                                                                          '21490854' from B.OMOPSV
code "Tidal volume.inspired":                                                                                            '36303816' from B.OMOPSV
code "Tidal volume.spontaneous --on ventilator":                                                                         '3017594' from B.OMOPSV
code "Tidal volume.spontaneous+mechanical --on ventilator":                                                              '3004732' from B.OMOPSV
code "Tidal volume.spontaneous+mechanical corrected for compressible gas volume --on ventilator":                        '3007828' from B.OMOPSV
code "Tidal volume.spontaneous+mechanical uncorrected for compressible gas volume --on ventilator":                      '3017707' from B.OMOPSV

concept "Tidal Volume Measurements": {
  "Expiratory tidal volume",
  "Inspiratory tidal volume",
  "Mandatory tidal volume",
  "Spontaneous tidal volume",
  "Tidal volume",
  "Tidal volume expired Respiratory system airway",
  "Tidal volume expired Respiratory system airway --on ventilator",
  "Tidal volume expired spontaneous corrected for compressible gas volume Respiratory system airway --on ventilator",
  "Tidal volume expired spontaneous uncorrected for compressible gas volume setting Ventilator",
  "Tidal volume expired spontaneous+mechanical corrected for compressible gas volume --on ventilator",
  "Tidal volume expired spontaneous+mechanical Respiratory system airway --on ventilator",
  "Tidal volume inspired spontaneous+mechanical --on ventilator",
  "Tidal volume inspired spontaneous+mechanical corrected for compressible gas volume --on ventilator",
  "Tidal volume inspired spontaneous+mechanical Measured --on ventilator",
  "Tidal volume setting Ventilator",
  "Tidal volume sigh spontaneous+mechanical --on ventilator",
  "Tidal volume Ventilator --on ventilator",
  "Tidal volume.inspired",
  "Tidal volume.spontaneous --on ventilator",
  "Tidal volume.spontaneous+mechanical --on ventilator",
  "Tidal volume.spontaneous+mechanical corrected for compressible gas volume --on ventilator",
  "Tidal volume.spontaneous+mechanical uncorrected for compressible gas volume --on ventilator"
}
