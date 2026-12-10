library "IndicateQi06InfectionRateDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include "IndicateQi06InfectionRate" called "Qi06"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval: visitWithPeriods.visit
        return all (visitWithPeriods.overlappingPeriods) period
          let cvcExposureCount: Count("Qi06"."CVC Device Exposures" d
                                        where convert d to Interval<DateTime> overlaps period),
              crbiCount:        Count("Qi06"."Catheter-related Bloodstream Infection Conditions" c
                                        where convert c to Interval<DateTime> overlaps period),
              ventilationCount: Count("Qi06"."Ventilation Procedures" p
                                        where convert p to Interval<DateTime> overlaps period),
              vapCount:         Count("Qi06"."Ventilator associated Pneumonia Conditions" c
                                        where convert c to Interval<DateTime> overlaps period)
          return all {
                       period: period,
                       values: {
                                 cvcExposureCount * 1.0, // force Decimal
                                 crbiCount        * 1.0,
                                 ventilationCount * 1.0,
                                 vapCount         * 1.0
                               }
                     }
  )
