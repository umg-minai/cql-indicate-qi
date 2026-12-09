// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Concept set(s)
// * Ramsay sedation scale, version 1.2.0 (1 direct entries) [modified 2026-10-20]
// * Richmond Agitation-Sedation Scale (RASS), version 1.1.3 (1 direct entries) [modified 2026-06-10]

// Do not edit

library "SedationAssessment"

include IndicateQiBase called B

code "Ramsay sedation scale (SNOMED)":             '4105091' from B.OMOPSV
code "Richmond Agitation Sedation Scale (SNOMED)": '1447532' from B.OMOPSV

concept "Sedation assessment": {
  "Ramsay sedation scale (SNOMED)",
  "Richmond Agitation Sedation Scale (SNOMED)"
}
