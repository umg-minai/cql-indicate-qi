library "IndicateQi02WeaningDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include IntubatedPeriods

include "IndicateQi02Weaning" called "Qi02"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval:                 visitWithPeriods.visit,
          ventilationProceduresForVisit: "Qi02"."Ventilation Procedures for Visit"(visitInterval),
          intubatedPeriodsForVisit:      "Qi02"."Intubated Periods for Visit"(visitInterval),
          mechanicalVentilationPeriods:  "Qi02"."Mechanical Ventilation Periods for Visit"(visitInterval)
        return all (visitWithPeriods.overlappingPeriods) period
                     let breathingTrialCount:            Count("Qi02"."Trial of Spontaneous Breathing Procedures" p
                                                                 where convert p to Interval<DateTime> overlaps period),
                         extubationProcedureCount:       Count(IntubatedPeriods."Extubation Procedures" p
                                                                 where convert p to Interval<DateTime> overlaps period),
                         inadvertentExtubationCount:     Count("Qi02"."Inadvertent Extubation Events" e
                                                                 where convert e to DateTime during period),
                         periodWithoutVentilationCount:  Count("Qi02"."Periods without Ventilation" p
                                                                 where     p overlaps period
                                                                       and duration in minutes of (convert p to Interval<DateTime>) >= 5),
                         breathingTrial:                 "Qi02"."Is Spontaneous Breathing Trial in Period"(period),
                         "ventilatedFor48Hours":         "Qi02"."Mechanically Ventilated for at least 48 Hours within"(
                                                           mechanicalVentilationPeriods, period
                                                         ),
                         ventilationProcedures:          Exists((ventilationProceduresForVisit) i
                                                                  where i overlaps period),
                         intubated:                      Exists((intubatedPeriodsForVisit) i
                                                                  where i overlaps period)
                           return all {
                                        period: period,
                                        values: {
                                                  convert breathingTrialCount           to Decimal,
                                                  convert extubationProcedureCount      to Decimal,
                                                  convert inadvertentExtubationCount    to Decimal,
                                                  convert periodWithoutVentilationCount to Decimal,
                                                  if breathingTrial         then 1.0 else 0.0,
                                                  if "ventilatedFor48Hours" then 1.0 else 0.0,
                                                  if ventilationProcedures  then 1.0 else 0.0,
                                                  if intubated              then 1.0 else 0.0
                                                }
                                      }
  )
