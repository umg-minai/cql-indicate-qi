// This library contains a list of concepts which designate insulin
// /ingredients/. These ingredients are used to filter the DrugStrength entries
// for the insulin /drugs/ defined in the InsulinDrugs library. Such a
// filtering is necessary because insulin drugs often contain multiple
// ingredients and some of those are not insulin variants.

library "InsulinIngredients"

include OMOPFunctions

include IndicateQiBase called B

code "insulin aspart":                  '1567198'  from B.OMOPSV
code "insulin aspart protamine, human": '1531601'  from B.OMOPSV
code "insulin aspart, human":           '1567198'  from B.OMOPSV
code "insulin degludec":                '35602717' from B.OMOPSV
code "insulin detemir":                 '1516976'  from B.OMOPSV
code "insulin glargine":                '1502905'  from B.OMOPSV
code "insulin glulisine, human":        '1544838'  from B.OMOPSV
code "insulin isophane":                '46221581' from B.OMOPSV
code "insulin, prompt zinc, beef":      '19090244' from B.OMOPSV
code "insulin, regular, human":         '1596977'  from B.OMOPSV

concept "Insulin Ingredients": {
  "insulin aspart",
  "insulin aspart protamine, human",
  "insulin aspart, human",
  "insulin degludec",
  "insulin detemir",
  "insulin glargine",
  "insulin glulisine, human",
  "insulin isophane",
  "insulin, prompt zinc, beef",
  "insulin, regular, human"
}

define "Insulin Ingredient Concepts":
  ("Insulin Ingredients".codes) c return all OMOPFunctions.ToOMOPConcept(c)
