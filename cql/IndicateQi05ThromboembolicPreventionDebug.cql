library "IndicateQi05ThromboembolicPreventionDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include "IndicateQi05ThromboembolicPrevention" called "Qi05"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      return all (visitWithPeriods.overlappingPeriods) p
        let drugExposure: Exists(("Qi05"."Anticoagulation Drug Exposures") e
                                   where (convert e to Interval<DateTime>) overlaps p)
          return all {
                       period: p,
                       values: {
                                 if drugExposure then 1.0 else 0.0
                               }
                     }
  )
