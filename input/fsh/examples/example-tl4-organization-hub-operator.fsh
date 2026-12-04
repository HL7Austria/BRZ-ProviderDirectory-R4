Instance: OrganizationAlpenConnectServicesGmbH
InstanceOf: BRZPDOrganizationPGKHubOperator
Title: "AlpenConnect Services GmbH"
Description: "This example illustrates a FHIR Organization instance representing an approved PGK Hub operator conforming to the PGK Hub Operator profile. The organization has successfully completed the formal approval process and is assigned Trust Level 4."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-4

* active = true

* identifier[+].type = http://terminology.hl7.org/CodeSystem/v2-0203#TAX "Tax ID number"
* identifier[=].system = "urn:oid:1.2.40.0.10.2.0.3.1"
* identifier[=].value = "ATU87654321"

* identifier[+].system = "urn:publicid:gv.at:baseid+XFN"
* identifier[=].value = "FN 654321b"

* name = "AlpenConnect Services GmbH"
* alias = "AlpenConnect"
* type = http://terminology.hl7.org/CodeSystem/organization-type#bus "Non-Healthcare Business or Corporation"

* telecom[+].system = #email
* telecom[=].value = "office@alpenconnect.example"

* address[+].city = "Graz"
* address[=].country = "AT"