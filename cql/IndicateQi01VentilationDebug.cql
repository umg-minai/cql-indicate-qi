library "IndicateQi01VentilationDebug" version '1.0.0'

using OMOP version 'v5.4'

include OMOPHelpers

include TimePeriods called T

include IntubatedPeriods

include "IndicateQi01Ventilation" called "Qi01"

context Patient

define "Debug Results":
  Flatten(
    (T."Visits with 24-hour Periods") visitWithPeriods
      let visitInterval:               visitWithPeriods.visit,
          inInitialPopulationForVisit: "Qi01"."Is in Initial Population"(visitInterval),
          measurementsInVisit:         ("Qi01"."PEEP Measurements") m
                                         where m in visitInterval
                                         return all m
        return all (visitWithPeriods.overlappingPeriods) p
          let measurementsInPeriod:        (measurementsInVisit) m
                                             where m in p
                                             return all m,
              peepTimes:                   (measurementsInPeriod) m
                                             return all convert m to DateTime,
              peepQuantity:                Median(
                                             (measurementsInPeriod) m
                                               return all convert m to Quantity
                                           ),
              tidalVolume:                 Median(
                                             "Qi01"."Usable Tidal Volume Measurements" m
                                               where m in p
                                               return all m
                                           ),
              tidalVolumeLocf:             Median(
                                             (peepTimes) t
                                               return all "Qi01"."Tidal Volume LOCF"(t)
                                           ),
              plateauPressure:             Median(
                                             "Qi01"."Plateau Pressure Measurements" m
                                               where m in p
                                               return all m
                                           ),
              plateauPressureLocf:         Median(
                                             (peepTimes) t
                                               return all "Qi01"."Effective Plateau Pressure"(t)
                                           ),
              pressureDifference:          Median(
                                             (measurementsInPeriod) m
                                               let peepQuantity:    convert m to Quantity,
                                                   peepTime:        convert m to DateTime,
                                                   plateauPressure: "Qi01"."Effective Plateau Pressure"(peepTime)
                                                 return all plateauPressure - peepQuantity
                                           ),
              recommendedPEEP:             Median(
                                             (peepTimes) t
                                               return all "Qi01"."Recommended PEEP for PaO2"(t)
                                           ),
              ventilationProcedureCount:   Count(
                                             "Qi01"."Ventilation Procedures" o
                                               where convert o to Interval<DateTime> overlaps p
                                               return all o
                                           ),
              intubationTubeExposureCount: Count(
                                             IntubatedPeriods."Intubation Tube Exposures" e
                                               where convert e to Interval<DateTime> overlaps p
                                               return all e
                                           ),
              ardsCondition:               if Exists("Qi01"."ARDS Condition Periods in Period"(p)) then 1.0 else 0.0,
              paO2:                        Median(
                                             "Qi01"."PaO2 Measurements" m
                                               where m in p
                                               return all m
                                           ),
              paO2Locf:                    Median(
                                             (peepTimes) t
                                               return all "Qi01"."PaO2 LOCF"(t)
                                           ),
              fiO2:                        Median(
                                             "Qi01"."FiO2 Measurements" m
                                               where m in p
                                               return all m
                                           ),
              fiO2Locf:                    Median(
                                             (peepTimes) t
                                               return all "Qi01"."FiO2 LOCF"(t)
                                           )
          return all {
                       period: p,
                       values: {
                                 (convert peepQuantity          to 'cm[H2O]').value as Decimal,
                                 (convert tidalVolume           to 'mL')     .value as Decimal,
                                 (convert tidalVolumeLocf       to 'mL')     .value as Decimal,
                                 (convert plateauPressure       to 'cm[H2O]').value as Decimal,
                                 (convert plateauPressureLocf   to 'cm[H2O]').value as Decimal,
                                 (convert pressureDifference    to 'cm[H2O]').value as Decimal,
                                 (convert recommendedPEEP       to 'cm[H2O]').value as Decimal,
                                 convert ventilationProcedureCount                  to Decimal,
                                 convert intubationTubeExposureCount                to Decimal,
                                 ardsCondition,
                                 (convert paO2                  to 'mm[Hg]') .value as Decimal,
                                 (convert paO2Locf              to 'mm[Hg]') .value as Decimal,
                                 (convert fiO2                  to '%')      .value as Decimal,
                                 (convert fiO2Locf              to '%')      .value as Decimal
                               }
                     }
  )
