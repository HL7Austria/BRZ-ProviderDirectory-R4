Instance: OrganizationSanitaetshausAlpenVital
InstanceOf: PGKHubRegisteredOrganization
Title: "Sanitätshaus AlpenVital GmbH"
Description: "This example illustrates a fictional medical equipment supplier registered by a PGK Hub operator. The organization receives and processes prescriptions for medical aids and assistive devices. As the organization is not registered in the Austrian eHVD, it is assigned Trust Level 2."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-2

* active = true
* name = "Sanitätshaus AlpenVital GmbH"

* telecom[+].system = #email
* telecom[=].value = "office@alpenvital.example"
* telecom[=].use = #work

* address[+].use = #work
* address[=].type = #both
* address[=].city = "Graz"
* address[=].postalCode = "8010"
* address[=].country = "AUT"
