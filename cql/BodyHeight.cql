// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Body height, version 1.2.0 (15 direct entries) [modified 2026-11-15]

// Do not edit

library "BodyHeight"

include IndicateQiBase called B

code "Body height (SNOMED)":                            '607590' from B.OMOPSV
code "Body height (LOINC)":                             '3036277' from B.OMOPSV
code "Body height --lying (LOINC)":                     '3014149' from B.OMOPSV
code "Body height --post partum (LOINC)":               '3013842' from B.OMOPSV
code "Body height --preoperative (LOINC)":              '3008989' from B.OMOPSV
code "Body height --standing (LOINC)":                  '3015514' from B.OMOPSV
code "Body height --used for drug calculation (LOINC)": '37020737' from B.OMOPSV
code "Body height measure (SNOMED)":                    '4177340' from B.OMOPSV
code "Body height Measured (LOINC)":                    '3023540' from B.OMOPSV
code "Recumbent body height (SNOMED)":                  '600652' from B.OMOPSV
code "Standing height (SNOMED)":                        '4093975' from B.OMOPSV

concept "Body height": {
  "Body height (SNOMED)",
  "Body height (LOINC)",
  "Body height --lying (LOINC)",
  "Body height --post partum (LOINC)",
  "Body height --preoperative (LOINC)",
  "Body height --standing (LOINC)",
  "Body height --used for drug calculation (LOINC)",
  "Body height measure (SNOMED)",
  "Body height Measured (LOINC)",
  "Recumbent body height (SNOMED)",
  "Standing height (SNOMED)"
}
