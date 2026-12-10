library "IndicateQi04GlucoseControlDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include IntubatedPeriods

include "IndicateQi04GlucoseControl" called "Qi04"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      return all (visitWithPeriods.overlappingPeriods) p
        let glucose: Median(
                       ("Qi04"."Glucose Measurements") m
                         where m in p
                         return all "Qi04"."Ensure Glucose Level in mol/L"(m)
                     )
          return all {
                       period: p,
                       values: { glucose.value as Decimal }
                     }
  )
