library "InsulinStrengthTest" version '1.0.0'

using OMOP version 'v5.4'

include "TestUtilities" called T

include "InsulinStrength" called I

// Tests for "Insulin Strength in IU"

define "Mock Concept Insulin":
  OMOP.Concept{conceptId: 1, conceptName: 'Insulin'}

define "Mock Concept [U]": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for [U]',
  conceptCode: '[U]'
}

define "Mock Concept [IU]": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for [IU]',
  conceptCode: '[IU]'
}

define "Mock Concept [iU]": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for [iU]',
  conceptCode: '[iU]'
}

define "Mock Concept [hp_X]": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for [hp_X]',
  conceptCode: '[hp_X]'
}

define "Mock Concept mg": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for mg',
  conceptCode: 'mg'
}

define "Mock Concept mg/ml": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for mg/ml',
  conceptCode: 'mg/ml'
}

define "Mock Concept [IU]/ml": OMOP.Concept{
  conceptId:   1,
  conceptName: 'Mock concept for [IU]/ml',
  conceptCode: '[IU]/ml'
}

define "Insulin Strength in IU 0":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{ drugConcept:       "Mock Concept Insulin",
                                     ingredientConcept: "Mock Concept Insulin",
                                     amountUnitConcept: null }
                )
      return if actual is null then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 0')


define "Insulin Strength in IU 1":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept [U]"}
                )
      return if actual ~ {quantity: 1 '[IU]', perVolume: false} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 1')

define "Insulin Strength in IU 2":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept [IU]"}
                )
      return if actual ~ {quantity: 1 '[IU]', perVolume: false} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 2')

define "Insulin Strength in IU 3":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept [iU]"}
                )
      return if actual ~ {quantity: 1 '[IU]', perVolume: false} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 3')

define "Insulin Strength in IU 4":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept [hp_X]"}
                )
      return if actual ~ {quantity: 0 '[IU]', perVolume: false} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 4')

define "Insulin Strength in IU 5":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept mg"}
                )
      return if actual ~ {quantity: 28.8 '[IU]', perVolume: false} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 5')

define "Insulin Strength in IU 6":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept mg/ml"}
                )
      return if actual ~ {quantity: 28.8 '[IU]', perVolume: true} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 6')

define "Insulin Strength in IU 7":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountUnitConcept: "Mock Concept [IU]/ml"}
                )
      return if actual ~ {quantity: 1 '[IU]', perVolume: true} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 7')

define "Insulin Strength in IU 8":
  (1) _
    let actual: I."Insulin Strength in IU"(
                  OMOP.DrugStrength{drugConcept:       "Mock Concept Insulin",
                                    ingredientConcept: "Mock Concept Insulin",
                                    amountValue:       2,
                                    amountUnitConcept: "Mock Concept [U]"}
                )
      return if actual ~ {quantity: 2 '[IU]', perVolume: false} then
               true
             else
               T.SimpleTestFailure('Insulin Strength in IU ' + ' 8')


// Results

define Results: {
  "Insulin Strength in IU 0",
  "Insulin Strength in IU 1",
  "Insulin Strength in IU 2",
  "Insulin Strength in IU 3",
  "Insulin Strength in IU 4",
  "Insulin Strength in IU 5",
  "Insulin Strength in IU 6",
  "Insulin Strength in IU 7",
  "Insulin Strength in IU 8"
}
