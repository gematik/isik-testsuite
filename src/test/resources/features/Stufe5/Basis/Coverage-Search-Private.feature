# language: en
@Stufe5
@Basis
@Mandatory
@ISiKCapabilityStatementVersicherungsverhaeltnisRolle
@Coverage-Search-Private
Feature: Testing search parameters against a resource of type "private" Coverage (@Coverage-Search-Private)

  @Precondition
  Scenario: Precondition
    Given the Test Description: "The system under test MUST find a previously created resource when searched using the parameter and return it in the search results (SEARCH)."
    Given the Preconditions:
    """
      - The Coverage-Read-Private test case must have been executed successfully beforehand.
    """

  Scenario: Read and Validation of the CapabilityStatement
    When Get FHIR resource at "http://fhirserver/metadata" with content type "json"
    And CapabilityStatement contains interaction "search-type" for resource "Coverage"

  Scenario Outline: Validation of the search parameter definitions in the CapabilityStatement
    And CapabilityStatement contains definition of search parameter "<searchParamValue>" of type "<searchParamType>" for resource "Coverage"

    Examples:
      | searchParamValue | searchParamType |
      | _id              | token           |
      | _count           | number          |
      | status           | token           |
      | type             | token           |
      | beneficiary      | reference       |
      | payor            | reference       |

  @Optional
  Scenario Outline: Optional Validation of the search parameter definitions in the CapabilityStatement
    And CapabilityStatement contains definition of search parameter "<searchParamValue>" of type "<searchParamType>" for resource "Coverage"

    Examples:
      | searchParamValue | searchParamType |
      | _tag             | token           |
      | subscriber       | reference       |

  Scenario: Search for the Coverage by ID
    When Get FHIR resource at "http://fhirserver/Coverage/?_id=${basis.coverage-read-private-id}" with content type "xml"
    And response bundle contains resource with ID "${basis.coverage-read-private-id}" with error message "The requested Coverage ${basis.coverage-read-private-id} is not contained in the response bundle"
    And FHIR current response body is a valid CORE resource and conforms to profile "https://hl7.org/fhir/StructureDefinition/Bundle"

  @Optional
  Scenario: Optional Search for the Condition by Tag and ID
    When Get FHIR resource at "http://fhirserver/Coverage/?_tag=${basis.tag-system}%7C${basis.tag-value}&_id=${basis.coverage-read-private-id}" with content type "xml"
    And FHIR current response body evaluates the FHIRPath 'entry.resource.count() > 0' with error message 'No search results were found'
    And FHIR current response body evaluates the FHIRPath "entry.resource.all(meta.tag.where(code='${basis.tag-value}').exists())" with error message 'There are search results, but they do not fully match the search criteria'
    And response bundle contains resource with ID "${basis.coverage-read-private-id}" with error message "The requested Coverage ${basis.coverage-read-private-id} is not contained in the response bundle."

  Scenario Outline: Search for the Coverage by Beneficiary and Payor
    When Get FHIR resource at "http://fhirserver/Coverage/?<searchParameter>=Patient/<searchValue>" with content type "xml"
    And FHIR current response body evaluates the FHIRPath 'entry.resource.count() > 0' with error message 'No search results were found'
    And FHIR current response body evaluates the FHIRPath 'entry.resource.all(<searchParameter>.reference.replaceMatches("/_history/.+","").matches("\\b${basis.patient-read-id}$"))' with error message 'There are search results, but they do not fully match the search criteria'

    Examples:
      | searchParameter | searchValue             |
      | beneficiary     | ${basis.patient-read-id} |
      | payor           | ${basis.patient-read-id} |

  Scenario: Search for the Coverage Coverage by Beneficiary (Chaining)
    When Get FHIR resource at "http://fhirserver/Coverage/?beneficiary.identifier=${basis.patient-read-identifier-system}%7C${basis.patient-read-identifier-value}" with content type "xml"
    And FHIR current response body evaluates the FHIRPath 'entry.resource.count() > 0' with error message 'No search results were found'
    And element "beneficiary" in all bundle resources references resource with ID "${basis.patient-read-id}"

  Scenario: Search for the Coverage by Status and Beneficiary
    When Get FHIR resource at "http://fhirserver/Coverage/?status=active&beneficiary=Patient/${basis.patient-read-id}" with content type "xml"
    And FHIR current response body evaluates the FHIRPath 'entry.resource.count() > 0' with error message 'No search results were found'
    And FHIR current response body evaluates the FHIRPath "entry.resource.all(status = 'active')" with error message 'There are search results, but they do not fully match the search criteria'
    And element "beneficiary" in all bundle resources references resource with ID "${basis.patient-read-id}"

  Scenario: Search for the Coverage by Type of Insurance and Beneficiary
    When Get FHIR resource at "http://fhirserver/Coverage/?beneficiary=Patient/${basis.patient-read-id}&type=http://fhir.de/CodeSystem/versicherungsart-de-basis%7CSEL" with content type "xml"
    And FHIR current response body evaluates the FHIRPath 'entry.resource.count() > 0' with error message 'No search results were found'
    And FHIR current response body evaluates the FHIRPath "entry.resource.all(type.coding.where(system = 'http://fhir.de/CodeSystem/versicherungsart-de-basis').code = 'SEL')" with error message 'There are search results, but they do not fully match the search criteria'
    And element "beneficiary" in all bundle resources references resource with ID "${basis.patient-read-id}"
