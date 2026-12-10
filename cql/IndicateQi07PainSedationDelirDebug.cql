library "IndicateQi07PainSedationDelirDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include "IndicateQi07PainSedationDelir" called "Qi07"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval: visitWithPeriods.visit
        return all (visitWithPeriods.overlappingPeriods) period
          let painAssessmentCount:     Count("Qi07"."Pain Assessment Measurements" m
                                         where convert m to DateTime during period),
              sedationAssessmentCount: Count("Qi07"."Sedation Assessment Measurements" m
                                         where convert m to DateTime during period),
              deliriumAssessmentCount: Count("Qi07"."Delirium Assessment Measurements" m
                                         where convert m to DateTime during period)
          return all {
                       period: period,
                       values: {
                                 painAssessmentCount     * 1.0, // force Decimal
                                 sedationAssessmentCount * 1.0,
                                 deliriumAssessmentCount * 1.0
                               }
                     }
  )
