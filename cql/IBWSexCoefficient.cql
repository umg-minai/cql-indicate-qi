// This file has been generated automatically.
// generated.yaml says by which tool version and from which data dictionary commit.
//
// Custom concept set defined in config.yaml

// Do not edit

library "IBWSexCoefficient"

include IndicateQiElements called E

code "Gender Female (Gender)": '8532' from E.OMOPSV
code "Gender Male (Gender)":   '8507' from E.OMOPSV

concept "IBW sex coefficient": {
  "Gender Female (Gender)",
  "Gender Male (Gender)"
}
