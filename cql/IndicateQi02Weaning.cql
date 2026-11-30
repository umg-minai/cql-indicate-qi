// Name     02 - Weaning
// Version  1.0
//
// Description:
//   The duration of mechanical ventilation should be as short as
//   possible. Daily spontaneous breathing trials seem to be important for a
//   fast weaning.

library "IndicateQi02Weaning" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include Intervals called I
include TimePeriods called T
include IndicateQiUtilities called U
include IndicateQiElements called elm

include IntubatedPeriods

code "Invasive Ventilation Procedure": '37158404' from elm.OMOPSV

concept "Ventilation Procedure": {
  "Invasive Ventilation Procedure"
}

code "Trial of Spontaneous Breathing Procedure": '4308797' from elm.OMOPSV

concept "Trial of Spontaneous Breathing": {
  "Trial of Spontaneous Breathing Procedure"
}

code "Inadvertent Extubation Event": '4231838' from elm.OMOPSV

context Patient

define "Ventilation Procedures":
  [ProcedureOccurrence: "Ventilation Procedure"] p
    let i: U.EnsureDateTimeInterval(p)
      where i is not null and i overlaps elm."Review Period"
      return all p

define "Ventilation Periods":
  "Ventilation Procedures" p return all convert p to Interval<DateTime>

define "Trial of Spontaneous Breathing Procedures":
  [ProcedureOccurrence: "Trial of Spontaneous Breathing"] p
    let i: U.EnsureDateTimeInterval(p)
      where i is not null and i overlaps elm."Review Period"
      return all p
      sort by procedureDatetime

define "Inadvertent Extubation Events":
  [Observation: "Inadvertent Extubation Event"] o
    where o during elm."Review Period"
    return all o
    sort by observationDatetime

define "Periods without Ventilation":
  I.SubtractFromInterval(elm."Review Period", "Ventilation Periods")

// Mechanical Ventilation and Spontaneous Breathing Trials

define function "Ventilation Procedures for Visit"(visitInterval Interval<DateTime>):
  "Ventilation Procedures" p
    let procedureInterval: convert p to Interval<DateTime>
      where procedureInterval overlaps visitInterval
      return all procedureInterval

define function "Intubated Periods for Visit"(visitInterval Interval<DateTime>):
  I.UnionIntervals(
    IntubatedPeriods."Intubated Periods via Device Exposure" i
      where i overlaps visitInterval
      return all i,
    IntubatedPeriods."Intubated Periods via Procedure" intubationPeriod
      where intubationPeriod overlaps visitInterval
      return all intubationPeriod
  )

define function "Mechanical Ventilation Periods for Visit"(visitInterval Interval<DateTime>):
  // A period of mechanical ventilation is characterized by the presence of an
  // intubation tube and simultaneous ventilation.
  collapse(I.IntersectIntervals(
             "Ventilation Procedures for Visit"(visitInterval),
             "Intubated Periods for Visit"(visitInterval)
           ))

define function "Is Spontaneous Breathing Trial in Period"(period Interval<DateTime>):
     Exists("Trial of Spontaneous Breathing Procedures" p
              where convert p to Interval<DateTime> overlaps period)
  or Exists(IntubatedPeriods."Extubation Procedures" p
              where convert p to Interval<DateTime> overlaps period)
  or Exists("Inadvertent Extubation Events" e
              where convert e to DateTime during period)
  or Exists("Periods without Ventilation" p
              where     p overlaps period
                    and duration in minutes of (convert p to Interval<DateTime>) >= 5)

// Quality Indicator

define function "Is in Initial Population"(visitInterval Interval<DateTime>):
  AgeInYearsAt(start of visitInterval) >= 18

define function "Mechanically Ventilated for at least 48 Hours within"(
    mechanicalVentilationPeriods List<Interval<DateTime>>,
    periodInterval               Interval<DateTime>
  ):
  // We compute a true value for the 24-hour period if a
  // mechanical ventilation episode (ventilation + intubation tube) that
  // overlaps the 24-hour period has been ongoing for at least 48 hours
  // at some point during the period.  A mechanical ventilation episode that
  // has been going on for less time at the end of the 24-hour period
  // does not require any intervention so neither counting the 24-hour
  // period as a failure nor as a success makes sense.
  //
  // Since all expected interventions (trial of spontaneous breathing,
  // extubation, lack of ventilation) require an interruption of the
  // mechanical ventilation, we check whether a mechanical ventilation
  // episode has been ongoing for at least 48 hours by checking whether
  // mechanical ventilation has been performed for at least 47 hours of
  // the 48 hours in question.
  //
  // We aggregate the ventilation time in seconds via "duration in seconds of"
  // because "duration in hours of" rounds down to complete hours.  As a
  // result, multiple short interruptions could remove multiple whole hours
  // from the aggregated result.
  (1) _
    let relevantPeriod:  Interval[start of periodInterval - 48 hours,
                                  end of periodInterval],
        secondsInPeriod: (mechanicalVentilationPeriods) i aggregate r starting 0:
                           r + duration in seconds of (i intersect relevantPeriod)
      return Quantity{value: secondsInPeriod, unit: 's'} >= 47 'h'

define "Visit Results":
  (T."Visits with 24-hour Periods") visitWithPeriods
    let visitInterval:                visitWithPeriods.visit,
        inInitialPopulationForVisit:  "Is in Initial Population"(visitInterval),
        mechanicalVentilationPeriods: "Mechanical Ventilation Periods for Visit"(
                                        visitInterval
                                      )
      return all (visitWithPeriods.fullyContainedPeriods) period
                   return all elm."Period Result"(
                     period,
                         inInitialPopulationForVisit
                     and "Mechanically Ventilated for at least 48 Hours within"(
                           mechanicalVentilationPeriods, period
                         ),
                     if "Is Spontaneous Breathing Trial in Period"(period) then
                       1
                     else
                       0,
                     1
                   )

define Result: elm."Overall Result"(Patient, "Visit Results")

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval:                  visitWithPeriods.visit,
          ventilationProceduresForVisit: "Ventilation Procedures for Visit"(visitInterval),
          intubatedPeriodsForVisit:      "Intubated Periods for Visit"(visitInterval),
          mechanicalVentilationPeriods:  "Mechanical Ventilation Periods for Visit"(visitInterval)
        return all (visitWithPeriods.overlappingPeriods) period
                     let breathingTrialCount:            Count("Trial of Spontaneous Breathing Procedures" p
                                                                 where convert p to Interval<DateTime> overlaps period),
                         extubationProcedureCount:       Count(IntubatedPeriods."Extubation Procedures" p
                                                                 where convert p to Interval<DateTime> overlaps period),
                         inadvertentExtubationCount:     Count("Inadvertent Extubation Events" e
                                                                 where convert e to DateTime during period),
                         periodWithoutVentilationCount:  Count("Periods without Ventilation" p
                                                                 where     p overlaps period
                                                                       and duration in minutes of (convert p to Interval<DateTime>) >= 5),
                         breathingTrial:                 "Is Spontaneous Breathing Trial in Period"(period),
                         "ventilatedFor48Hours":         "Mechanically Ventilated for at least 48 Hours within"(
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
