// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Custom concept set defined in config.yaml

// Do not edit

library "InsulinIngredients"

include OMOPFunctions
include IndicateQiBase called B

code "insulin aspart (RxNorm Extension)":        '35198096' from B.OMOPSV
code "insulin aspart protamine, human (RxNorm)": '1531601' from B.OMOPSV
code "insulin aspart, human (RxNorm)":           '1567198' from B.OMOPSV
code "insulin degludec (RxNorm)":                '35602717' from B.OMOPSV
code "insulin detemir (RxNorm)":                 '1516976' from B.OMOPSV
code "insulin glargine (RxNorm)":                '1502905' from B.OMOPSV
code "insulin glulisine, human (RxNorm)":        '1544838' from B.OMOPSV
code "insulin isophane (RxNorm)":                '46221581' from B.OMOPSV
code "insulin lispro (RxNorm)":                  '1550023' from B.OMOPSV
code "insulin lispro protamine, human (RxNorm)": '1513876' from B.OMOPSV
code "insulin, pork (RxNorm)":                   '42899447' from B.OMOPSV
code "insulin, prompt zinc, beef (RxNorm)":      '19090244' from B.OMOPSV
code "insulin, regular, human (RxNorm)":         '1596977' from B.OMOPSV
code "insulin, regular, pork (RxNorm)":          '1586346' from B.OMOPSV
code "lente insulin, human (RxNorm)":            '1513849' from B.OMOPSV

concept "Insulin Ingredients": {
  "insulin aspart (RxNorm Extension)",
  "insulin aspart protamine, human (RxNorm)",
  "insulin aspart, human (RxNorm)",
  "insulin degludec (RxNorm)",
  "insulin detemir (RxNorm)",
  "insulin glargine (RxNorm)",
  "insulin glulisine, human (RxNorm)",
  "insulin isophane (RxNorm)",
  "insulin lispro (RxNorm)",
  "insulin lispro protamine, human (RxNorm)",
  "insulin, pork (RxNorm)",
  "insulin, prompt zinc, beef (RxNorm)",
  "insulin, regular, human (RxNorm)",
  "insulin, regular, pork (RxNorm)",
  "lente insulin, human (RxNorm)"
}

define "Insulin Ingredient Concepts":
  ("Insulin Ingredients".codes) c return all OMOPFunctions.ToOMOPConcept(c)
