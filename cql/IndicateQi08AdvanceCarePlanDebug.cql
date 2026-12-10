library "IndicateQi08AdvanceCarePlanDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include "IndicateQi08AdvanceCarePlan" called "Qi08"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval: visitWithPeriods.visit
        return all (visitWithPeriods.overlappingPeriods) period
          let carePlanAgreedCount:    Count("Qi08"."Advance Care Plan Agreed Observations" o
                                              where convert o to DateTime during period),
              consultationCount:      Count("Qi08"."Consultation with Patient Observations" o
                                              where convert o to DateTime during period),
              decisionAuthorityCount: Count("Qi08"."Decision Authority Documented Observations" o
                                              where convert o to DateTime during period)
          return all {
                       period: period,
                       values: {
                                 carePlanAgreedCount    * 1.0, // force Decimal
                                 consultationCount      * 1.0,
                                 decisionAuthorityCount * 1.0
                               }
                     }
  )
