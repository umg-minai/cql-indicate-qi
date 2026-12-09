// This file has been generated automatically from
// commit ed47895b904941be91a0e959eb4a58af9bb763cc of
// https://github.com/indicate-eu/data-dictionary
// Concept set(s)
// * Positive End-Expiratory Pressure (PEEP) (7 direct entries) [modified 2026-08-20]

// Do not edit

library "PEEPMeasurements"

include IndicateQiBase called B

code "Best positive end expiratory pressure":               '4160171' from B.OMOPSV
code "Extrinsic PEEP Respiratory system":                   '42528515' from B.OMOPSV
code "Intrinsic PEEP Respiratory system":                   '3035822' from B.OMOPSV
code "Positive end expiratory pressure":                    '4353713' from B.OMOPSV
code "Positive end expiratory pressure setting":            '4216746' from B.OMOPSV
code "Positive end expiratory pressure setting Ventilator": '3022875' from B.OMOPSV
code "Total PEEP Respiratory system":                       '42527140' from B.OMOPSV

concept "PEEPMeasurements": {
  "Best positive end expiratory pressure",
  "Extrinsic PEEP Respiratory system",
  "Intrinsic PEEP Respiratory system",
  "Positive end expiratory pressure",
  "Positive end expiratory pressure setting",
  "Positive end expiratory pressure setting Ventilator",
  "Total PEEP Respiratory system"
}
