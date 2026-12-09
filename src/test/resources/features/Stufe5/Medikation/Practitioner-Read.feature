# language: en
@Stufe5
@Medikation
@Mandatory
@ISiKCapabilityStatementLeistungserbringerRolle
@Practitioner-Read
Feature: Read Information from a resource of type Practitioner (@Practitioner-Read)

  @Precondition
  Scenario: Precondition
    Given the Test Description: "The system under test must return the complete resource in response to an HTTP GET request to its URL (READ)."
    Given the Preconditions:
    """
      - The test dataset must have been entered in the system under test according to the specifications (manually).
      - The ID of the corresponding FHIR resource for this test dataset must be stored in the configuration variable 'medication-practitioner-id'.

      Create a Practitioner resource with these fields:

      * First name: Walter
      * Last name: Musterarzt
      * Gender: male
      * Lifelong Doctor number (Arztnummer): 444444400
      * Unified training number (EFN): 123456789123456
      * Telematik-ID: 123456789
      * Address: Unter den Linden 3 10117 Berlin
      * Address (district): Berlin-Mitte
      * Gender: Male
      * (Optional) Tag: Value defined through the configuration variables 'tag-value' and 'tag-system'
    """

  Scenario: Read and Validation of the CapabilityStatement
    When Get FHIR resource at "http://fhirserver/metadata" with content type "json"
    And CapabilityStatement contains interaction "read" for resource "Practitioner"

  Scenario: Read and Validate Practitioner resource by its ID
    When Get FHIR resource at "http://fhirserver/Practitioner/${medikation.medication-practitioner-id}" with content type "xml"
    And FHIR current response body is a valid isik5 resource and conforms to profile "https://gematik.de/fhir/isik/StructureDefinition/ISiKPersonImGesundheitsberuf"
    And resource has ID "${medikation.medication-practitioner-id}" with error message "The ID does not match the expected value"
    And TGR current response with attribute "$..gender.value" matches "male"
    And FHIR current response body evaluates the FHIRPath "name.where(use='official').given.matches('Walter')"
    And FHIR current response body evaluates the FHIRPath "name.where(use='official').family.matches('Musterarzt')"
    And FHIR current response body evaluates the FHIRPath "identifier.where(system='https://fhir.kbv.de/NamingSystem/KBV_NS_Base_ANR').exists().not() or (identifier.where(system='https://fhir.kbv.de/NamingSystem/KBV_NS_Base_ANR').exists() and identifier.where(system='https://fhir.kbv.de/NamingSystem/KBV_NS_Base_ANR').value = '444444400')" with error message 'The found LANR number does not match the requirement'
    And FHIR current response body evaluates the FHIRPath "identifier.where(system='http://fhir.de/sid/bundesaerztekammer/efn').exists().not() or (identifier.where(system='http://fhir.de/sid/bundesaerztekammer/efn').exists() and identifier.where(system='http://fhir.de/sid/bundesaerztekammer/efn').value = '123456789123456')" with error message 'The found EFN value does not match the requirement'
    And FHIR current response body evaluates the FHIRPath "identifier.where(system='https://gematik.de/fhir/sid/telematik-id').exists().not() or identifier.where(system='https://gematik.de/fhir/sid/telematik-id' and value = '123456789').exists()" with error message 'The Telematik-ID does not match the expected value'
    And FHIR current response body evaluates the FHIRPath "address.where(type = 'both' and city = 'Berlin' and postalCode = '10117' and country = 'DE' and line = 'Unter den Linden 3' and line.extension.where(url = 'http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetName' and value = 'Unter den Linden').exists() and line.extension.where(url = 'http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-houseNumber' and value = '3').exists()).exists()" with error message 'The address does not match the expected value'
    And FHIR current response body evaluates the FHIRPath "address.extension.where(url = 'http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-precinct' and (value as string) = 'Berlin-Mitte').exists()" with error message 'District is incorrectly specified'
