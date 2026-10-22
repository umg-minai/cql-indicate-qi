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

include IndicateQiElements called elm
include TimePeriods called T

include BehavioralPainScaleBPS
include NumericPainRatingScale
include VisualAnalogPainScale
include RichmondAgitationSedationScaleRASS
include RamsaySedationScale
include "3MinuteDiagnosticInterviewForCAMDefinedDelirium3DCAM"
include "4AsTestForDeliriumScreening"
include ConfusionAssessmentMethodForTheIntensiveCareUnitCAMICU
include DeliriumDetectionScoreDDS
include DeliriumObservationScreeningDOSScale
include "DeliriumRatingScaleRevised98DRSR98"
include IntensiveCareDeliriumScreeningChecklistICDSC
include NursingDeliriumScreeningScaleNuDESC

// Pain Assessment

concept "Pain Assessment Measurement": {
  BehavioralPainScaleBPS."Behavioral Pain Scale (BPS) (INDICATE)",
  NumericPainRatingScale."Numeric Pain Rating Scale (SNOMED)",
  VisualAnalogPainScale."Visual analog pain scale (SNOMED)"
}

// Sedation Assessment

concept "Sedation Assessment Measurement": {
  RichmondAgitationSedationScaleRASS."Richmond Agitation Sedation Scale (SNOMED)",
  RamsaySedationScale."Ramsay sedation scale (SNOMED)"
}

// Delirium Assessment

concept "Delirium Assessment Measurement": {
  "3MinuteDiagnosticInterviewForCAMDefinedDelirium3DCAM"."3-minute Diagnostic Interview for CAM-defined Delirium (3D-CAM) (INDICATE)",
  "4AsTestForDeliriumScreening"."4AT - 4 A's Test (SNOMED)",
  ConfusionAssessmentMethodForTheIntensiveCareUnitCAMICU."Confusion Assessment Method for the Intensive Care Unit (CAM-ICU) (INDICATE)",
  DeliriumDetectionScoreDDS."Delirium Detection Score (DDS) (INDICATE)",
  DeliriumObservationScreeningDOSScale."Delirium Observation Screening (DOS) scale (INDICATE)",
  "DeliriumRatingScaleRevised98DRSR98"."Delirium Rating Scale-revised-98 (DRS-R-98) (INDICATE)",
  IntensiveCareDeliriumScreeningChecklistICDSC."Intensive Care Delirium Screening Checklist (SNOMED)",
  NursingDeliriumScreeningScaleNuDESC."Nursing Delirium Screening Scale (Nu-DESC) (INDICATE)"
}

context Patient

define "Pain Assessment Measurements":
  [Measurement: "Pain Assessment Measurement"] m
    return all m sort by measurementDatetime

define "Sedation Assessment Measurements":
  [Measurement: "Sedation Assessment Measurement"] m
    return all m sort by measurementDatetime

define "Delirium Assessment Measurements":
  [Measurement: "Delirium Assessment Measurement"] m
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
  (elm."Measurements with Neighbors"(measurements)) m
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
                   return all elm."Period Result"(
                     period,
                     inInitialPopulationForVisit,
                     (shiftsWithCounts) s aggregate r starting 0:
                       r + if s.shiftPeriod during period then
                         s.satisfiedCount
                       else
                         0,
                     3 * Count((shifts) s where s during period)
                   )

define Result: elm."Overall Result"(Patient, "Visit Results")


define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval: visitWithPeriods.visit
        return all (visitWithPeriods.overlappingPeriods) period
          let painAssessmentCount:      Count("Pain Assessment Measurements" m
                                          where convert m to DateTime during period),
              sedationAssessmentCount:  Count("Sedation Assessment Measurements" m
                                          where convert m to DateTime during period),
              deliriumAssessmentCount:  Count("Delirium Assessment Measurements" m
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
