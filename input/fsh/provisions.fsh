Instance: fsh-provisions-example
InstanceOf: Consent
Title: "FSH defined Consent with nested provisions"
Description: """
FSH Example of an R4 Consent consistent with the FHIR R6 [consent-provisions-example.svg](https://build.fhir.org/consent-provisions-example.svg) diagram and discussion in the [consent-notes.xml #provisions]https://build.fhir.org/consent.html#provisions) section, and the [consent-provisions-example](https://build.fhir.org/consent-provisions-example.html) resource

It should look like:

- permit OrgA for a given period
  - deny marketing
  - deny payment
    - permit Claims, ClaimResponse, and Account
  - deny Restricted data
  """
Usage: #example
* identifier[+].use = #official
* identifier[=].system = "http://example.org/consents"
* identifier[=].value = "consent-provisions-example"
* status = #active
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy
* category[+].coding = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy
* dateTime = "2026-12-15"
* patient = Reference(ex-patient)
* performer = Reference(http://example.org/organizations/ex-organization)
* organization = Reference(http://example.org/organizations/ex-organization)
* sourceAttachment.contentType = #image/svg+xml
* sourceAttachment.url = "https://build.fhir.org/consent-provisions-example.svg"
* policyRule.coding = http://terminology.hl7.org/CodeSystem/consentpolicycodes#hipaa-auth
* provision.type = #permit
* provision.actor[+].role.coding = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#IRCP
* provision.actor[=].reference.identifier.system = "http://example.org/organizations"
* provision.actor[=].reference.identifier.value = "OrgA"
* provision.actor[=].reference.display = "Org A"
* provision.period.start = "2020-01-01"
* provision.period.end = "2022-12-31"
* provision.provision[+].purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#HMARKT
* provision.provision[=].type = #deny
* provision.provision[+].purpose = http://terminology.hl7.org/CodeSystem/v3-ActReason#HPAYMT
* provision.provision[=].type = #deny
* provision.provision[=].provision[+].type = #permit
* provision.provision[=].provision[=].data[+].reference.type = http://hl7.org/fhir/fhir-types#Claim
* provision.provision[=].provision[=].data[=].reference.display = "Claim"
* provision.provision[=].provision[=].data[=].meaning = #instance
* provision.provision[=].provision[=].data[+].reference.type = http://hl7.org/fhir/fhir-types#ClaimResponse
* provision.provision[=].provision[=].data[=].reference.display = "ClaimResponse"
* provision.provision[=].provision[=].data[=].meaning = #instance
* provision.provision[=].provision[=].data[+].reference.type = http://hl7.org/fhir/fhir-types#Account
* provision.provision[=].provision[=].data[=].reference.display = "Account"
* provision.provision[=].provision[=].data[=].meaning = #instance
* provision.provision[+].securityLabel = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R
* provision.provision[=].type = #deny
