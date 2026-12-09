// This file contains basic definitions that are shared between the different
// libraries in this repository.  For shared technical definitions, see
// IndicateQiUtilities.cql.  For shared clinical definitions see
// IndicateQiElements.cql.

library "IndicateQiBase" version '1.0.0'

using OMOP version 'v5.4'

// The default ensures that all data is processed if no review period
// is given.
parameter "Review Period"
    default Interval[@1005-04-05T00:00:00.0, @3025-04-20T00:00:00.0)

// Terminology
// The OMOPSV (OMOP Standard Vocabulary) codesystem is built-in and
// uses the OMOP concept id as code.
// SV = Standardized Vocabulary
// In the hierarchical variant, each concept designates the sets of
// its ancestors (which includes the concept itself).
codesystem OMOPSV: 'https://fhir-terminology.ohdsi.org'
codesystem "OMOPSV Hierarchy": 'https://fhir-terminology.ohdsi.org?hierarchical'
