library "IndicateQi09MobilisationDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include "IndicateQi09Mobilisation" called "Qi09"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval: visitWithPeriods.visit
        return all (visitWithPeriods.overlappingPeriods) period
          let mobilizationCount: Count("Qi09"."Mobilisation Procedures" p
                                         where (convert p to Interval<DateTime>) overlaps period),
              orderCount:        Count("Qi09"."Order to not Mobilise Observations" o
                                         where (convert o to DateTime) during period)
          return all {
                       period: period,
                       values: {
                                 mobilizationCount * 1.0, // force Decimal
                                 orderCount        * 1.0
                               }
                     }
  )
