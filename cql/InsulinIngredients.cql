// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Custom concept set defined in config.yaml

// Do not edit

library "InsulinIngredients"

include OMOPFunctions
include IndicateQiElements called E

code "insulin aspart protamine, human (RxNorm)": '1531601' from E.OMOPSV
code "insulin aspart, human (RxNorm)":           '1567198' from E.OMOPSV
code "insulin degludec (RxNorm)":                '35602717' from E.OMOPSV
code "insulin detemir (RxNorm)":                 '1516976' from E.OMOPSV
code "insulin glargine (RxNorm)":                '1502905' from E.OMOPSV
code "insulin glulisine, human (RxNorm)":        '1544838' from E.OMOPSV
code "insulin isophane (RxNorm)":                '46221581' from E.OMOPSV
code "insulin lispro (RxNorm)":                  '1550023' from E.OMOPSV
code "insulin, prompt zinc, beef (RxNorm)":      '19090244' from E.OMOPSV
code "insulin, regular, human (RxNorm)":         '1596977' from E.OMOPSV

concept "Insulin Ingredients": {
  "insulin aspart protamine, human (RxNorm)",
  "insulin aspart, human (RxNorm)",
  "insulin degludec (RxNorm)",
  "insulin detemir (RxNorm)",
  "insulin glargine (RxNorm)",
  "insulin glulisine, human (RxNorm)",
  "insulin isophane (RxNorm)",
  "insulin lispro (RxNorm)",
  "insulin, prompt zinc, beef (RxNorm)",
  "insulin, regular, human (RxNorm)"
}

define "Insulin Ingredient Concepts":
  ("Insulin Ingredients".codes) c return all OMOPFunctions.ToOMOPConcept(c)
