// Name     03 - Feeding
// Version  1.0
//
// Description:
//   Early nutrition of critically ill patients is associated with an
//   improved outcome.  It should start within 24 to 48 hours of admission
//   and should be enough to meet individuals daily calorie requirement.
//   The calorie target is calculated by the insulin requirement and/or
//   phosphate measurements in a blood sample on a daily basis.

library "IndicateQi03Feeding" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers
include OMOPFunctions

include IndicateQiUtilities called U
include IndicateQiElements  called E

include TimePeriods      called T
include LocalTimeGermany called L

include EnergyRequirementPer24Hours
include ContraindicationToFeeding
include EnergyIntakePer24Hours
include EnergyIntakePerHour
include EnergyIntakePerAdministration
include CarbonDioxideProductionVCO2
include RenalReplacementTherapyRRT
include PhosphateInBlood

include InsulinDrugs
include InsulinIngredients
include InsulinStrength

context Patient

// Measurements and Procedures

define "Phosphate Measurements":
  [Measurement: PhosphateInBlood."Phosphate in blood"] m
    return all m
    sort by measurementDatetime desc

define "Insulin Exposures":
  Flatten({
    // For drugs, only consider concepts that are proper descendants of
    // the respective "root" concept. The root concepts themselves will
    // be picked up by the next retrieve which targets ingredients.
    [DrugExposure: InsulinDrugs."Insulin Drugs"] d
      where     not (d.drugConcept ~ InsulinIngredients."Insulin Ingredients")
            and U.CheckDateTimeInterval(d)
      return all d,
    [DrugExposure: InsulinIngredients."Insulin Ingredients"] d
      where U.CheckDateTimeInterval(d)
      return all d
  })

define "Energy Requirement Observations":
  // Unit should be cal/d but could be reported as just cal in some
  // cases.  The function "Maybe Rewrite Calorie Unit" unifies both cases
  // to cal/d.
  [Observation: EnergyRequirementPer24Hours."Energy requirement per 24 hours"] o
    return all o
    sort by observationDatetime desc

define "Contraindication to Feeding Observations":
  [Observation: ContraindicationToFeeding."Contraindication to feeding"]

define "CO2 Production Rate Measurements":
  [Measurement: CarbonDioxideProductionVCO2."Carbon dioxide production (VCO2)"] m
    // AumcDB generates measurement rows with the "CO2 Production Rate"
    // concept from two different outputs of the (I assume) "IntelliBridge
    // Device Driver ED225" machine. The following is from the manual
    // "IntelliBridge Device Driver ED225 (Release B) for Maquet SERVO-n",
    // page 14:
    //
    //   VCO_2 ti | CO_2 tidal production (VTCO_2) | ml
    //   VCO_2    | CO_2 minute production (VCO_2) | ml/min
    //
    // Since only the "minute production" variable is usable for this
    // quality indicator, we filter based on the unit. Filtering like that
    // avoids encoding special knowledge regarding AumcDB or the device.
    where (convert m to 'mL/min') is not null

define "Energy Intake per Administration Measurements":
  // Unit should be [k]cal, J, or some other compatible energy unit.
  [Measurement: EnergyIntakePerAdministration."Energy intake per administration"] m
    where U.EnsureQuantityWithUnit('Discrete energy intake', m, 'kcal') is not null
          and m.measurementDatetime is not null // TODO(moringenj): error/warn about this?
    return all m

define "Energy Intake per 1 Hour Measurements":
  // Unit should be [k]cal/h, J/h, some other compatible energy/time unit.
  [Measurement: EnergyIntakePerHour."Energy intake per hour"]  m
    where U.EnsureQuantityWithUnit('Discrete energy intake per 1 hour', m, 'kcal/h') is not null
          and m.measurementDatetime is not null // TODO(moringenj): error/warn about this?
    return all m

define "Energy Intake per Day Measurements":
  // Unit should be cal/d but could be reported as just cal in some
  // cases.  The function "Maybe Rewrite Calorie Unit" unifies both cases
  // to cal/d.
  [Measurement: EnergyIntakePer24Hours."Energy intake per 24 hours"] m
    where U.EnsureQuantity('Per day energy intake', m) is not null
          and m.measurementDatetime is not null // TODO(moringenj): error/warn about this?
    return all m

define "Renal Replacement Therapy Procedures":
  [ProcedureOccurrence: "RenalReplacementTherapyRRT"."Renal replacement therapy (RRT)"] p
    where U.CheckDateTimeInterval(p)
    return all p

define function "Last Phosphate Measurement in Period"(period Interval<DateTime>):
  (1) _
    let lastMeasurement: Last("Phosphate Measurements" m
                                where m.measurementDatetime in period
                                return all m)
      // The specification states that if there is no phosphate
      // measurement in the period, assume it was normal, that is
      // greater than 0.65 mmol/l.
      return if lastMeasurement is null then
               1 'mmol/L'
             else
               // Source for conversion factor:
               // https://www.imd-berlin.de/leistungsverzeichnis/einheitenrechner
               U."EnsureQuantityIn mol/L"(
                 'Blood Phosphate Measurement', lastMeasurement,
                 'mg/L', 'mmol/L', 0.0323
               )

// Return as a Quantity with unit [IU] the amount of insulin
// administered in exposure scaled by the fraction of exposure that
// temporally overlaps period (e.g. for a exposure of 10 hours of which 5
// hours overlap period, the returned value would be half the amount in
// exposure).  If the exposure occurs at an instant (the exposure interval has
// duration 0), return the full amount of the exposure.
//
// This function works correctly regardless of whether exposure and
// period do actually overlap.  However, the caller should check for an
// overlap first to avoid wasted computation.
define function "Insulin Strength for Period"(exposure DrugExposure,
                                              period   Interval<DateTime>):
  (1) _
    let exposureInterval: convert exposure to Interval<DateTime>,
        exposureStrength: InsulinStrength."Insulin Exposure"(
                            exposure,
                            InsulinIngredients."Insulin Ingredient Concepts"
                          )
      return case
               when duration in seconds of exposureInterval > 0 then
                 (1) __
                   let overlapInterval: exposureInterval intersect period,
                       overlapRatio:    duration in seconds of overlapInterval
                                        / duration in seconds of exposureInterval
                     return overlapRatio * exposureStrength
               when start of exposureInterval in period then
                 exposureStrength
               else
                 0 '[IU]'
             end

define function "Total Insulin Rate in Period"(period Interval<DateTime>):
  (1) _
    let totalInsulin: Sum(
                        "Insulin Exposures" e
                          where (convert e to Interval<DateTime>) overlaps period
                          return all "Insulin Strength for Period"(e, period)
                      ),
        periodHours:  Quantity{
                        value: duration in hours of period,
                        unit:  'h'
                      }
      return totalInsulin / periodHours

define function "Maybe Rewrite Calorie Unit"(quantity        Quantity,
                                             observationTime DateTime):
  // Assume that energy requirement/intake will be reported with
  // one of several possible units:
  // * (convertible to) cal/d is what we need and can remain unchanged
  // * (convertible to) cal very likely still refers to the daily requirement.
  //   We simply rewrite the unit without changing the value.
  // * (convertible to) cal/kg/(24.h) has to be multiplied by a suitable body
  //   weight measurement.  If we cannot find such a body weight measurement,
  //   we report an error.
  // * (convertible to) cal/kg is like the previous case except that we
  //   additionally rewrite the intermediate result from cal to cal/d.
  case
    when quantity is null then
      null
    when convert quantity to 'cal/d' is not null then
      quantity
    when convert quantity to 'cal' is not null then
      Quantity{ value: (convert quantity to 'cal').value, unit: 'cal/d' }
    when convert quantity to 'kcal/kg/(24.h)' is not null then
      (1) _
        let bodyWeight: E."Most Recent Body Weight Measurement Before"(observationTime)
          return if bodyWeight is not null then
                   quantity * bodyWeight // cal/d or equivalent
                 else
                   U.SignalProblemWithValue(
                     'Energy requirement ' + ToString(quantity.value) +
                     + ' ' + quantity.unit + ' is expressed proportional to'
                     + ' body weight but there is no suitable body weight '
                     + 'measurement',
                     null
                   )
    when convert quantity to 'cal/kg' is not null then
      (1) _
        let bodyWeight: E."Most Recent Body Weight Measurement Before"(observationTime)
          return if bodyWeight is not null then
                   Quantity{
                     value: (convert (quantity * bodyWeight) to 'cal').value,
                     unit:  'cal/d'
                   }
                 else
                   U.SignalProblemWithValue(
                     'Energy requirement ' + ToString(quantity.value) +
                     + ' ' + quantity.unit + ' is expressed proportional to'
                     + ' body weight but there is no suitable body weight '
                     + 'measurement',
                     null
                   )
    else
      U.SignalProblemWithValue('Could not convert the energy requirement unit '
                               + '\'' + quantity.unit + '\' to cal/d', null)
  end

// Return the daily energy requirement as a Quantity with unit kcal/d
// if there is a energy requirement observation in the given period.
// Otherwise return null.
define function "Last Energy Requirement Observation in Period"(period Interval<DateTime>):
  (1) _
    let observation:     Last("Energy Requirement Observations" o
                                where o.observationDatetime in period
                                return all o),
        // The following are all null if observation is null.
        quantity:        convert observation to Quantity,
        observationTime: convert observation to DateTime
      return "Maybe Rewrite Calorie Unit"(observation, observationTime)

define function "Median CO2 Production Rate in Period"(period Interval<DateTime>):
  Median("CO2 Production Rate Measurements" m
           where (convert m to DateTime) in period
           return all convert m to Quantity)

define function "Energy Intake per Day in Period"(period Interval<DateTime>):
  // There should be exactly one such measurement in each 24-hour period.
  (1) _
    let measurements:    "Energy Intake per Day Measurements" m
                           where m in period
                           return all m,
        measurement:     case Count(measurements)
                           when 0 then
                             null
                           when 1 then
                             First(measurements)
                           else
                             Message(First(measurements), true, '400', 'Warning',
                                     'Multiple calorie intake measurements in'
                                     + ' 24-hour period; using first measurement')
                         end,
        // The following are all null if measurement is null. The
        // conversions to Quantity and DateTime cannot fail because they
        // have been checked as part of the retrieve.
        quantity:        convert measurement to Quantity,
        measurementTime: convert measurement to DateTime
      return "Maybe Rewrite Calorie Unit"(quantity, measurementTime)

define function "Discrete Energy Intake in Period"(period Interval<DateTime>):
  // Return null if no discrete energy intake measurements are recorded within
  // PERIOD. Otherwise, sum up the energies of the individual measurements.
  (1) _
    let "summedEnergy1": ("Energy Intake per 1 Hour Measurements") m
                           aggregate r starting (null as Quantity):
                             if m in period then
                               (1) __
                                 // This conversion cannot fail because it has
                                 // been checked as part of the retrieve.
                                 let quantity: convert
                                               ((convert m to Quantity) * 1 'h')
                                               to 'kcal'
                                   return if r is null then
                                            quantity
                                          else
                                            r + quantity
                             else
                               r,
        "summedEnergy2": ("Energy Intake per Administration Measurements") m
                           aggregate r starting ("summedEnergy1"):
                             if m in period then
                               (1) __
                                 // This conversion cannot fail because it has
                                 // been checked as part of the retrieve.
                                 let quantity: convert
                                               (convert m to Quantity)
                                               to 'kcal'
                                   return if r is null then
                                            quantity
                                          else
                                            r + quantity
                             else
                               r
      return if "summedEnergy2" is null then
               null
             else
               Quantity{value: "summedEnergy2".value, unit: 'kcal/d'}

define function "Energy Intake in Period"(period Interval<DateTime>):
  // If there is a measurement for the 24-hour total energy intake within
  // PERIOD, use that measurement. Otherwise fall back to the summed-up
  // discrete energy intake measurements. The latter can also be null if there
  // are no recorded discrete energy intakes within PERIOD.
  Coalesce("Energy Intake per Day in Period"(period),
           "Discrete Energy Intake in Period"(period))

define function "Renal Replacement Therapy Procedure in Period"(period Interval<DateTime>):
  Exists("Renal Replacement Therapy Procedures" p
           where (convert p to Interval<DateTime>) overlaps period
           return all p)

//

define function "Initial Calorie Target via CO2 Production Rate"(previousPeriod Interval<DateTime>):
  (1) _
    let bodyMassIndex:            E."Body Mass Index Before"(end of previousPeriod),
        "co2Production":          "Median CO2 Production Rate in Period"(previousPeriod),
        "co2ProductionIn ml/min": convert "co2Production" to 'ml/min'
      return if     bodyMassIndex is not null
                and "co2ProductionIn ml/min" is not null then
               Quantity{
                 value: "co2ProductionIn ml/min".value
                        * 8.19
                        * if bodyMassIndex < 30 'kg/m2' then
                            1
                          else
                            0.6,
                 unit: 'kcal/d'
               }
             else
               null

define function "Initial Calorie Target via BMI"(targetTime DateTime):
  (1) _
    let bodyMassIndex: E."Body Mass Index Before"(targetTime),
        bodyWeight:    E."Most Recent Body Weight Measurement Before"(targetTime),
        bodyHeight:    E."Most Recent Body Height Measurement Before"(targetTime)
      return case
               when bodyMassIndex is not null
                    and bodyWeight is not null
                    and bodyMassIndex < 30 'kg/m2' then
                 24 'kcal/d/kg' * U.EnsureQuantityWithUnit('Body weight', bodyWeight, 'kg')
               when bodyMassIndex is not null
                    and bodyWeight is not null
                    and bodyMassIndex <= 50 'kg/m2' then
                 14 'kcal/d/kg' * U.EnsureQuantityWithUnit('Body weight', bodyWeight, 'kg')
               when bodyHeight is not null then
                 (1) __
                   let bodyHeightQuantity: U.EnsureQuantity('Body height', bodyHeight)
                     return if bodyHeightQuantity is null then
                              null
                            else
                              24 'kcal/d/kg'
                              * E."Ideal Body Weight for Height"(
                                  bodyHeightQuantity,
                                  Patient.genderConcept
                                )
               else
                 null
             end

// Compute the initial calorie target in kcal/d with the given
// temporal interval indicating the previous day.  The previous day is
// important because the initial calorie target can be computed in
// multiple ways, all of which are time-dependent:
//
// * Via a documented energy requirement in which case the newest such
//   observation before the indicated time should be used
//
// * Via the CO2 production rate in which case, again, the newest such
//   observation before the indicate time should be used
//
// * Via the body mass index (BMI) which can use a documented body mass index
//   or a computed ideal body weight (IBW) for deriving the energy requirement.
//   The BMI or IBW are derived from time-dependent observations.
define function "Initial Calorie Target"(previousDay Interval<DateTime>):
  (1) _
    // TODO(moringenj): what temporal interval should we consider for the energy requirement?
    let energyRequirement: "Last Energy Requirement Observation in Period"(previousDay)
      return if energyRequirement is not null then
               energyRequirement
             else if "Median CO2 Production Rate in Period"(previousDay) is not null then
               "Initial Calorie Target via CO2 Production Rate"(previousDay)
             else
               (1) __
                 let viaBMI: "Initial Calorie Target via BMI"(end of previousDay)
                   return if viaBMI is null then
                            U.SignalProblemWithValue(
                                    'Could not determine initial calorie target'
                                    + ' via documented energy requirement,'
                                    + ' observed CO2 production rate or body'
                                    + ' mass index (neither documented nor'
                                    + ' computed)', null)
                          else
                            viaBMI

define function "Calorie Target for 24-hour Period"(previousTarget Quantity,
                                                    previousPeriod Interval<DateTime>,
                                                    period         Interval<DateTime>,
                                                    dayOfVisit     Integer):
  if dayOfVisit = 0 then
    null // No target for first 24-hour period
  else
    (1) _
      let initialCalorieTarget: "Initial Calorie Target"(previousPeriod),
          maybePreviousInsulin: "Total Insulin Rate in Period"(previousPeriod),
          previousInsulin:      if maybePreviousInsulin is null then
                                  0 '[IU]/h'
                                else
                                  maybePreviousInsulin,
          rawTarget:            case

                                  when dayOfVisit = 1 then
                                    0.75 * initialCalorieTarget

                                  when     not "Renal Replacement Therapy Procedure in Period"(previousPeriod)
                                       and "Last Phosphate Measurement in Period"(period) < 0.65 'mmol/l'
                                       and previousInsulin <= 4 '[IU]/h'
                                       and previousTarget >= 0.5 * initialCalorieTarget then
                                    0.25 * initialCalorieTarget

                                  when previousInsulin < 2 '[IU]/h' then
                                    previousTarget + 0.25 * initialCalorieTarget

                                  when previousInsulin in Interval[2 '[IU]/h', 4 '[IU]/h'] then
                                    previousTarget - 0.25 * initialCalorieTarget

                                  when previousInsulin > 4 '[IU]/h' then
                                    previousTarget - 0.5 * initialCalorieTarget

                                  else // NOTE(moringenj): should be unreachable
                                    U.SignalProblemWithValue(
                                      'No matching case; previousInsulin '
                                      + (if previousInsulin is not null then
                                           ToString(previousInsulin)
                                         else
                                           'null')
                                      + ' previousTarget '
                                      + (if previousTarget is not null then
                                           ToString(previousTarget)
                                         else
                                           'null'),
                                      null)
                                end
        // Clamp calorie target to [0, Initial Calorie Target]; the
        // value could be outside of this range due to the unchecked
        // additions and subtractions above.  Exception: the target for
        // day 0 is null.
        return if rawTarget is not null then
                 Max({0 'kcal/d', Min({rawTarget, initialCalorieTarget})})
               else
                 U.SignalProblemWithValue('Calorie target is null', null)

define function "24-hour Periods with Results"(periods List<Interval<DateTime>>):
  (periods) p aggregate r starting ({
                                      previousPeriod: null,
                                      previousTarget: null,
                                      dayOfVisit:     0,
                                      results:        {}
                                    }):
    (1) _
      // In the following, if target is null (which is the case when
      // dayOfVisit is 0), result is true.  If "Energy Intake in
      // Period"(p) is null, result is also null and then the results
      // property of the accumulator is left unchanged so the period
      // not counted as "good".
      let target: "Calorie Target for 24-hour Period"(
                    r.previousTarget,
                    r.previousPeriod,
                    p,
                    r.dayOfVisit
                  ),
          actual: "Energy Intake in Period"(p),
          result: if target is null then
                    false
                  else
                    0.9 * target <= actual and actual <= 1.1 * target
        return {
                 previousPeriod: p,
                 previousTarget: target,
                 dayOfVisit:     r.dayOfVisit + 1,
                 results:        if result then
                                   Flatten({r.results, {p}})
                                 else
                                   r.results
               }

define function "24-hour Periods with appropriate Energy Intake"(periods List<Interval<DateTime>>):
  "24-hour Periods with Results"(periods).results

// Quality Indicator

define function "Is in Initial Population"(visitInterval Interval<DateTime>):
  AgeInYearsAt(start of visitInterval) >= 18

define "Visit Results":
  // Timeline for one visit:
  //
  // * Incomplete 24-hour period
  //   Ignored; No QI result
  // * First complete 24-hour period ("day 0", CTD0)
  //   Calorie target CTD0: no calorie target
  //   No QI result
  // * Second complete 24-hour period ("day 1", CTD1)
  //   calorie target CTD1: 0.75 * ICT
  //   QI result unless contraindication
  // * Third complete 24-hour period ("day i", CTDi)
  //   Calorie target CTDi: according to formula
  //   QI result unless contraindication
  // ...
  // * Last complete 24-hour period ("day i", CTDi)
  //   Calorie target CTDi: according to formula
  //   QI result unless contraindication
  // * Incomplete 24-hour period
  //   Ignored; No QI result
  (T."Visits with 24-hour Periods") visitWithPeriods
    let inInitialPopulationForVisit: "Is in Initial Population"(visitWithPeriods.visit),
        goodPeriods:                 "24-hour Periods with appropriate Energy Intake"(
                                       visitWithPeriods.fullyContainedPeriods
                                     )
      // Produce QI results according to the timeline above:
      // * Skip (no QI result) the first complete 24-hour period
      // * Skip (no QI result) any period which contains a contraindication
      //   observation
      return all (Skip(visitWithPeriods.fullyContainedPeriods, 1)) period
                   where not Exists("Contraindication to Feeding Observations" o
                                      where o in period
                                      return all o)
                   return all E."Period Result"(
                     period,
                     inInitialPopulationForVisit,
                     // There is either 0 or 1 good periods during period.
                     // TODO: we can probably change this to p = period later
                     Count((goodPeriods) p where p during period),
                     1
                   )

define Result: E."Overall Result"(Patient, "Visit Results")
