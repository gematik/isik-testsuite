<img align="right" alt="gematik logo" width="250" height="47" src="imgs/gematik_logo.png"/> <br/>

# Release Notes

## Release 3.2.4

### fixed

- Corrected the execution of Report Sanitizer (https://github.com/gematik/isik-testsuite/issues/55)
- Split optional search-parameter examples into separately tagged Scenario Outlines so mandatory-only reports can be validated (https://github.com/gematik/isik-testsuite/issues/56)

## Release 3.2.3

### fixed

- Made all `Location` search parameter scenarios except `_id` and `_count` optional
- Updated the `List` search by `date` to check that all returned Lists match the searched date and Patient, instead of expecting the List from the read test case in the results
- Updated the `MedicationRequest` search by `medication.code` to check that all returned MedicationRequests match the searched Medication code and Patient, instead of expecting the MedicationRequest from the read test case in the results. The search request now uses `_include=MedicationRequest:medication`, so that referenced Medications can be checked as well

## Release 3.2.2

### changed

- Changed the Practitioner example address to a valid address (`Unter den Linden 3, 10117 Berlin`), because some systems only accept valid addresses
- Changed the Practitioner LANR to a valid replacement LANR for emergency services (`444444400`), because some systems only accept valid LANRs
- Added "https://fhir.kbv.de/ValueSet/KBV_VS_SFHIR_ICD_DIAGNOSESICHERHEIT" in the excluded ValueSets for the validation

### fixed

- Added missing reference to SNOMED-CT Version for `Medikation` Test Scenarios (ANFISK-588)
- Restricted Encounter searches by Location and Patient to department-level contacts, preventing facility-level encounters from being validated against the ISiK profile (https://github.com/gematik/isik-testsuite/issues/48)
- Updated Encounter location assertions to allow the searched Location among multiple locations (https://github.com/gematik/isik-testsuite/issues/47)
- Made `_tag` search parameter scenarios optional for `AllergyIntolerance` and `Observation`
- Made `address` and `endpoint` search parameter scenarios optional for `Organization` 

## Release 3.2.1

### fixed

- Migrated empty-request header tables to Tiger 5.0.0's two-row format in Connect scope and optional Basis Binary
  scenarios, preserving the intended authorization headers

## Release 3.2.0

### changed

- Updated Tiger Framework to 5.0.0
- 
### fixed

- Corrected the ICU VitalSignMinimal ideal body weight observation timestamp to `2026-03-12T08:25:00+01:00`, consistent with the surrounding observations (https://github.com/gematik/isik-testsuite/issues/43)

## Release 3.1.1

### fixed

- Corrected the Vitalparameter GCS verbal response to LOINC answer `LA6561-0` (`Oriented`), consistent with the total score of 15 (https://github.com/gematik/isik-testsuite/pull/36)
- Corrected MedicationStatement rate preconditions and examples to use 375 mL at 125 mL/h for three daily
  administrations, and changed rate scenario sites to the SNOMED CT cephalic vein (https://github.com/gematik/isik-testsuite/pull/41)
- Corrected the MedicationAdministration rate ratio fixture to use SNOMED CT route `47625008` (`Intravenous route`) (https://github.com/gematik/isik-testsuite/pull/41)

## Release 3.1.0

### added

- Test Scenario for Location Update
- Added an ICU VitalSignMinimal read test for ideal body weight (ANFISK-586)
- Added a MedicationStatement read test for a `rateQuantity` rate (ANFPSE-3991)

### changed

- Updated Tiger Framework to 4.5.0
- Updated Project to run with Java 21 (Required by Tiger)
- Removal of `context.event` in DocumentReference-Read, since it's not Must-Support
- Added `http://fhir.de/CodeSystem/ifa/pzn` to the list of ignored CodeSystem in the validation plugin
- `RiskAssessment` Test Scenarios are now optional

### fixed

- Corrected `ValueSet-Read.feature` to accept also `fhirVersion` in Header (ANFISK-566)
  preconditions and assertions to use SNOMED CT `47625008` (Intravenous route),
  consistent with the required route ValueSet. (https://github.com/gematik/isik-testsuite/pull/35)
- Corrected the Stufe 5 GCS preconditions and assertions in Vitalparameter and
  ICU/VitalSignMinimal to use LOINC answer `LA6561-0` (Oriented), consistent with
  the specified total score of 15. (https://github.com/gematik/isik-testsuite/pull/35)
- Fix `Medikation` Test Fixtures, including custom ids (https://github.com/gematik/isik-testsuite/pull/39)
- TestSuite report archives expose sensitive authorization data (ANFISK-561)
- Organization Count scenario does not test page size and requires optional Bundle total (ANFISK-580)
- All PUT update resources - missing If-Match in TIGER update tests (ANFISK-584)
- Bed-space setup instructions name the wrong configuration variable (ANFISK-577)

## Release 3.0.9

### changed

- Updated Tiger Framework to 4.4.5

## Release 3.0.8

### fixed

- Entrypoint in the Docker Image, due to changes in the upstream one.

## Release 3.0.7

### fixed

- Missing runtime dependency for Serenity Reports (`jackson-annotations`)

## Release 3.0.6

### changed

- Updated Tiger Framework to 4.4.4

## Release 3.0.5

### changed

- Updated Tiger Framework to 4.4.3

## Release 3.0.4

### changed

- Updated Tiger Framework to 4.4.2

### fixed

- Corrected `Connect` Module  unauthorized Condition search assertions for `patient/Patient.rs` and `patient/*.rs`
  to accept either `403 Forbidden` or `200 OK` with an empty search Bundle, while rejecting
  returned resources and positive result totals. (PR #20)
- Corrected `Connect` Module patient-scope search assertions to compare the bundled Patient's logical ID with the
  configured ID as a FHIRPath string, including IDs expanded to absolute/versioned URLs by HAPI,
  for both `patient/Patient.rs` and `patient/*.rs` scopes. (PR #20)

### added

- Added a report-collecting test runner that preserves each execution outside `target` and generates
  native Tiger/Serenity reports for the latest scenario results and all historical attempts. (PR #20) 

## Release 3.0.3

### fixed

- Corrected validation of IDs with `_count` in the Test `Account-Search` (in Module `Basis`)

## Release 3.0.2

### changed

- Added evaluation of `content.attachment.title` in the Test `DocumentReference-Read`
- Updated Tiger Framework to 4.4.1

## Release 3.0.1

### fixed

- ID used for the Test `DocumentReference-Post` (Module `Dokumentenaustausch`)

## Release 3.0.0

> [!IMPORTANT]
> **Breaking Change**: Tests for ISiK Level 3 have been removed
> **Breaking Change**: Test Resources IDs have been renamed/modified, please update them before running the Test Suite

### added

- ISiK Level 5 Modules:
    * `Connect`
    * `ICU Minimal`
    * `ICU Extended`
    * `Labor`

### changed

- Moved internal Cucumber Glue Code classes to the `de.gematik.isik.test.glue` package
- Parameter keys for user-provider data
- Updated ISiK Validation Plugin to Specification Version 5.1.3
- Updated dependencies

### removed

- ISiK Level 3 Modules, Validation Plugins and Settings

## Release 2.7.0

### added

- Capability Statement Test Cases for ISiK Level 5

### fixes

- ISiK Level 5 `DocumentReference-Read` test case had an invalid IHE code (`DOK` instead of `DUR` (ANFISK-538)

## Release 2.6.0

### added

- Test Cases for ISiK Level 5, Module **Vitalparameter**.
- Missing Test Cases for ISiK Level 5, Module **Basis** (`ISiKLebensZustand`)
- Test Cases for ISiK Level 5 Role-based Capabilities

### changed

- Added limitation of Search for all resources, when applying the search parameter `_count`
- Running tests per default for ISiK Level 5
- Updated ISIK 5 Validation Plugin to 1.0.2 (Spec Version 5.1.2)
- Updated Tiger Framework to version 4.3.1

### fixes

- Check for `Link-Type` in `Patient-Search-Extended` test case in Basis Module has been removed (ANFISK-539)
- Capability Statement `_tag` for Patient defined as Optional (ANFISK-541)
- Test `Patient-Update-Cancellation-Inactive-Fixture` uses a correct Id (ANFISK-543)

## Release 2.5.1

### changed

- Using real Addresses (including cities, postal codes) for resources (ANFISK-415)

## Release 2.5.0

### added

- Test Cases for ISiK Level 5, Module **Medikation**.

### changed

- Updated Tiger Framework to version 4.2.5
- Changed Condition-Read-Active ICD Code from F71.0 to J06.9 (Pull
  Request [#11](https://github.com/gematik/isik-testsuite/pull/11))

### fixed

- Restricted Search Parameters for ISiK 5 Search Test Cases (ANFISK-468, ANFISK-469, ANFISK-470)
- Bugfix ISIK 5 Appointment-Book test cases
- Bugfix ISIK 3 DocumentReference-Search-Client Capability

## Release 2.4.0

### added

- Test Cases for ISiK Level 5, Module **Dokumentenaustausch**.

### changed

- Updated ISiK Level 5 Plugin to version 1.0.1
- Updated Tiger Framework to version 4.2.1

### fixed

- Description of the test case `ValueSet-Read` (ANFISK-465)
- Corrected regex to allow whitespace between Content-Type parameters (Pull
  Request [#6](https://github.com/gematik/isik-testsuite/pull/6/))

## Release 2.3.0

### changed

- Added check for the Appointment Reference in the Test Case `Encounter-Appointment-Read` for ISiK Level 5, Module
  **Terminplanung**.
- Removed the usage of the `.env` file for the configuration of the Test cases. Instead, tests can be selected by
  passing the corresponding property `-DTESTS_TO_RUN`. See the [README](./README.md) for more details about it.
- Updated Tiger Framework to 4.1.17
- Updated Docker Image packages.

### fixed

- Execution of the Test Suite as a Docker Container has been corrected, by using a Volume for the storage of the Test
  Report and defined a new entry point, supporting the selection of ISiK Level 3 or 5. See the [README](./README.md) for
  more details.

## Release 2.2.1

### changed

- Updated documentation for the execution of the test suite, using the Docker Image from DockerHub.

## Release 2.2.0

### added

- Test Cases for ISiK Level 5, Module **Terminplanung**

### changed

- Updated dependencies

## Release 2.1.1

### changed

- Test for CapabilityStatement `tag` removed from `Location-Search` and `Organization-Search`

## Release 2.1.0

### added

- Test Cases for ISiK Level 5, Module **Basis**

### changed

- Renamed Tiger YAML Configuration files into `tiger-isik-stufe3.yaml` and `tiger-isik-stufe5.yaml`
- Renamed Maven Profiles into `stufe3` and `stufe5`
- Updated libraries

## Release 2.0.0

### changed

- Renamed Project to "ISiK Test Suite"
- Test Cases for ISiK Level 3 and newer levels are now combined in one Test Suite. By default, tests for Level 3 are
  executed. To run tests for e.g. Level 5 instead, you need to explicitly select the tag `@Stufe5`.
- Terminplanung Testcases have been updated with a valid Date
- Feature Bundles are now renamed as `feature-NAME-LEVEL-VERSION` (where LEVEL is either `stufe3` or `stufe5`).
- Updated libraries

### added

- Initial setup for ISiK Level 5 Test Cases (Module Basis)

## Release 1.5.2

### fixed

- Resolving evaluation of Content-Type as case-insensitive

## Release 1.5.1

### changed

- Dropped evaluation of Dosage text in `MedikationStatement-Read-Extended` Test Case.

## Release 1.5.0

### changed

- Updated TIGER Framework to version 4.1.9
- Updated ISIK3 Plugins to latest versions of Specifications (3.1.1)
- The Test-Case Appointment-Book has now an `@Optional` testcase for testing the booking with a specialty slice using a
  IHE `AerztlicheFachrichtungen` code.
    - If your server does not support this, run the test cases by providing the parameter `not @Optional`

## Release 1.4.0

### changed

- HTTP Headers are now verified case-insensitive

## Release 1.3.2

### changed

- The `DocumentReference-Post` testcase now allows the configuration of a custom `masterIdentifier` via the
  `testdata/dokumentenaustausch.yaml` file.

### fixed

- Removed the precondition from the `DocumentReference-Post` testcase to require the execution of the
  `DocumentReference-Read` one.

## Release 1.3.1

### changed

- Renamed Test Report archive to `test-report.zip`
- Updated Licenses

## Release 1.3.0

### added

- New Tag for the execution of the optional `Terminplanung` Communication tests: `@Communication`

### changed

- Test Scenario `Binary-Create` is now optional and executed only when the tag `@Communication` is provided
- Updated TIGER Framework to version 4.1.1

### fixed

- Matching Content-Type Charset in HTTP Headers is now case insensitive

## Release 1.2.0 (2025-05-06)

### added

- Possibility to provide HTTP Basic credentials or a Bearer token (cf. [README.md](./README.md#test-environment))
- docker image for the testsuite

### changed

- Synchronized test cases
  with [TITUS Release 3.6.3](https://wiki.gematik.de/spaces/EPA/pages/459883044/ISiK+Testmodul+in+Titus+-+Release+Notes)

## Release 1.1.0 (2024-08-30)

(sync with TITUS test cases v3.4.0)

### added

- Verification of TelematikID and precinct in Practitioner-Read test
- Verification of TelematikID as a search identifier in Practitioner-Search test
- Verification of patientInstruction and timing data in MedicationRequest-Read test

### changed

- Unified search test cases by medication code for MedicationRequest, MedicationAdministration and MedicationStatement
  resources
- Enabling use of reasonCode apart from reasonReference in MedicationStatement-Read test
- Enabling coding of timing information using multiple dosageInstruction elements in MedicationStatement-Read and
  MedicationRequest tests
- Enabling use of a dedicated Medication resource in MedicationRequest tests
- Enabling use of arbitrary values in dosage.text for MedicationAdministration and MedicationStatement tests
- Enabling use of arbitrary dates in List tests
- [TIGER Workflow UI](https://gematik.github.io/app-Tiger/Tiger-User-Manual.html#_workflow_ui) now starts by default.
  Change `lib.activateWorkflowUi` in `tiger.yaml` to `false` to disable it.

### fixed

- Verification of meta.tag in Appointment-Read test
- UCUM code for Tablette in MedicationUpdate test
- Corrupted HTML reports with Javascript error showing up for testcases with a template in title (e.g. Suche des
  Medikaments anhand des <title>)

## Release 1.0.0 (2024-07-17)

- initial implementation
