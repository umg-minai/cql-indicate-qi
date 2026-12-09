// Name     07 - Pain, Sedation and Delirium
// Version  1.0
//
// Description:
//   Critically ill patients on an intensive care unit are often exposed
//   to painful stimuli.  (Over-)sediation and Delirium is common (up to
//   80 % of all critically ill patients).  Monitoring/Detection is
//   important for early treatment and enforced by national guidelines
//   regularly, at least once per shift.  Due to the lack of monitoring
//   devices the assessment of scores is critical.

library "IndicateQi07PainSedationDelir" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include IndicateQiElements called E

include TimePeriods called T

include PainAssessment
include SedationAssessment
include DeliriumAssessment

context Patient

define "Pain Assessment Measurements":
  [Measurement: PainAssessment."Pain assessment"] m
    return all m sort by measurementDatetime

define "Sedation Assessment Measurements":
  [Measurement: SedationAssessment."Sedation assessment"] m
    return all m sort by measurementDatetime

define "Delirium Assessment Measurements":
  [Measurement: DeliriumAssessment."Delirium assessment"] m
    return all m sort by measurementDatetime

// Assessments

// NOTE(moringenj): We don't need the next measurement, only the previous one,
//                  but making a dedicated does not seem worth the effort.
define function "Are Conforming Assessments"(
    measurements List<Tuple{previous Measurement, current Measurement, next Measurement}>,
    isFirstShift Boolean
  ):
      Exists(measurements)
  and (isFirstShift
       or AllTrue(measurements m
                    return all (difference in hours
                                  between (convert m.previous to DateTime)
                                  and     (convert m.current  to DateTime)) <= 10))

define function "Measurements during Shift with Neighbors"(
    measurements List<Measurement>,
    shift        Interval<DateTime>
  ):
  (E."Measurements with Neighbors"(measurements)) m
    where (convert m.current to DateTime) during shift
    return all m

define function "Number of Satisfied Criteria in Shift"(
    shift        Interval<DateTime>,
    isFirstShift Boolean
  ):
    if "Are Conforming Assessments"("Measurements during Shift with Neighbors"(
                                     "Pain Assessment Measurements", shift
                                   ),
                                   isFirstShift) then
      1
    else
      0
  + if "Are Conforming Assessments"("Measurements during Shift with Neighbors"(
                                     "Sedation Assessment Measurements", shift
                                   ),
                                   isFirstShift) then
      1
    else
      0
  + if "Are Conforming Assessments"("Measurements during Shift with Neighbors"(
                                     "Delirium Assessment Measurements", shift
                                   ),
                                   isFirstShift) then
      1
    else
      0

// Shifts

define function "Counts for Shifts in Visit"(shifts List<Interval<DateTime>>):
  // Handle the first shift of each ICU visit specially since the
  // first measurement of that first shift does not (and cannot) have a
  // preceding measurement.
  Flatten({
            ({ First(shifts) }) s
              return all {
                shiftPeriod:    s,
                satisfiedCount: "Number of Satisfied Criteria in Shift"(s, true)
              },
            (Tail(shifts)) s
              return all {
                shiftPeriod:    s,
                satisfiedCount: "Number of Satisfied Criteria in Shift"(s, false)
              }
         })

// Quality Indicator

define function "Is in Initial Population"(visitInterval Interval<DateTime>):
  AgeInYearsAt(start of visitInterval) >= 18

define "Visit Results":
  (T."Visits with 24-hour Periods") visitWithPeriods
    let visitInterval:               visitWithPeriods.visit,
        inInitialPopulationForVisit: "Is in Initial Population"(visitInterval),
        // This returns only shifts that are fully contained in the
        // visit interval.  This behavior matches the requirement that
        // incomplete shifts which merely overlap the visit interval
        // should be ignored.
        shifts:                      T."Shifts during Period"(visitInterval),
        // This returns for each shift in the visit the number of satisfied
        // criteria (between 0 and 3) in that shift.
        shiftsWithCounts:            "Counts for Shifts in Visit"(shifts)
      return all (visitWithPeriods.overlappingPeriods) period
                   // If the number of shifts during period is 0, the
                   // quotient will be 0/0 which evaluates to null so
                   // that the period result is recognized as denominator
                   // exclusion.  Otherwise, the quotient evaluates to a
                   // conformance value that is one of the ratios
                   // 0/3, 1/3, ..., 3/3, 0/6, 1/6, ..., 6/6, 0/9, ..., 9/9.
                   return all E."Period Result"(
                     period,
                     inInitialPopulationForVisit,
                     (shiftsWithCounts) s aggregate r starting 0:
                       r + if s.shiftPeriod during period then
                         s.satisfiedCount
                       else
                         0,
                     3 * Count((shifts) s where s during period)
                   )

define Result: E."Overall Result"(Patient, "Visit Results")
