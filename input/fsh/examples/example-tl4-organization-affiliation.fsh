Instance: OrganizationAffiliationAmadeusSpitalAlpenConnect
InstanceOf: PGKHubAffiliation
Title: "Amadeus Spital - AlpenConnect PGK Hub Affiliation"
Description: "This example illustrates the affiliation between the fictional healthcare organization Amadeus Spital and the PGK Hub operator AlpenConnect Services GmbH. The hospital participates in PGK communication services through a hub operated by an external provider."
Usage: #example

* active = true

* meta.security[pgkTrustLevel].code = #tl-4

* organization = Reference(OrganizationAlpenConnectServicesGmbH)

* participatingOrganization = Reference(OrganizationAmadeusSpitalEHVD)

* code = https://pgk.elga.gv.at/CodeSystem/organization-affiliation-code#hub-participant



Instance: OrganizationAffiliationAlpenVitalAlpenConnect
InstanceOf: PGKHubAffiliation
Title: "Sanitätshaus AlpenVital - AlpenConnect PGK Hub Affiliation"
Description: "This example illustrates the affiliation between the fictional medical equipment supplier Sanitätshaus AlpenVital GmbH and the PGK Hub operator AlpenConnect Services GmbH. The medical equipment supplier is registered by the hub operator and participates in PGK communication services through its Matrix homeserver."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-4

* active = true

* meta.security[pgkTrustLevel] = http://pgk.elga.gv.at/CodeSystem/trust-level#tl-4

* organization = Reference(OrganizationAlpenConnectServicesGmbH)

* participatingOrganization = Reference(OrganizationSanitaetshausAlpenVital)

* code = https://pgk.elga.gv.at/CodeSystem/organization-affiliation-code#hub-participant
