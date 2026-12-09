// This file has been generated automatically from
// commit ed47895b904941be91a0e959eb4a58af9bb763cc of
// https://github.com/indicate-eu/data-dictionary
// Concept set(s)
// * Insulin Aspart, Human (1 direct entries) [modified 2026-04-09]
// * Insulin Degludec (1 direct entries) [modified 2026-04-09]
// * Insulin Detemir (1 direct entries) [modified 2026-04-09]
// * Insulin Glargine (1 direct entries) [modified 2026-04-09]
// * Insulin Glulisine, Human (1 direct entries) [modified 2026-04-09]

// Do not edit

library "InsulinDrugs"

include IndicateQiBase called B

code "insulin aspart, human":    '1567198' from B."OMOPSV Hierarchy"
code "insulin degludec":         '35602717' from B."OMOPSV Hierarchy"
code "insulin detemir":          '1516976' from B."OMOPSV Hierarchy"
code "insulin glargine":         '1502905' from B."OMOPSV Hierarchy"
code "insulin glulisine, human": '1544838' from B."OMOPSV Hierarchy"

concept "Insulin Drugs": {
  "insulin aspart, human",
  "insulin degludec",
  "insulin detemir",
  "insulin glargine",
  "insulin glulisine, human"
}
