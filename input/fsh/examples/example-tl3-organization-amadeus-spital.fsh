

//Amadeus Spital (TL3 GDA Organization)
//└── Abteilung für Innere Medizin (TL3 Organization)
//    └── Ambulanz für Kardiologie (TL3 Organization)
//        └── HealthcareService: Kardiologische Ambulanz (TL2)
//        └── PractitionerRole: Dr. Berger Specialist in Internal Medicine and Cardiology (TL3)
//        └── PractitionerRole: Dr. Berger Medical Training Mentor (TL2)
//        └── PractitionerRole: Frau Gruber Administrative Staff (TL2)
// └── Practitioner: Dr. Berger (TL3)

Instance: OrganizationAmadeusSpitalEHVD
InstanceOf: PGKTL3Organization
Title: "Amadeus Spital - eHVD Organization"
Description: "This example illustrates a healthcare organization registered in the Austrian eHVD and assigned Trust Level 3."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-3

* active = true

// Identifiers
* identifier[GDA-OID].system = "urn:ietf:rfc:3986"
* identifier[GDA-OID].value = "urn:oid:1.2.40.0.34.99.4613.3"
* identifier[GDA-OID].assigner.display = "Bundesministerium für Gesundheit"

* identifier[+].system = "urn:oid:1.2.40.0.34.4.10"
* identifier[=].value = "K101"
* identifier[=].assigner.display = "Österreichisches Bundesministerium für Gesundheit"

* identifier[+].system = "urn:oid:1.2.40.0.10.1.4.3.2"
* identifier[=].value = "123456789"
* identifier[=].assigner.display = "Dachverband der österreichischen Sozialversicherungsträger"

// Organization Type
* type[+] = https://termgit.elga.gv.at/CodeSystem/elga-gtelvogdarollen#300 "Allgemeine Krankenanstalt"

// Organization Name
* name = "Amadeus Spital"

// Address
* address[+].use = #work
* address[=].type = #both
* address[=].line[0] = "Mozartgasse 1-7 Haupteingang"

* address[=].line[0].extension[+].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-streetName"
* address[=].line[0].extension[=].valueString = "Mozartgasse"

* address[=].line[0].extension[+].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-houseNumber"
* address[=].line[0].extension[=].valueString = "1-7"

* address[=].line[0].extension[+].url = "http://hl7.org/fhir/StructureDefinition/iso21090-ADXP-additionalLocator"
* address[=].line[0].extension[=].valueString = "Haupteingang"

* address[=].line[0].extension[+].url = "https://fhir.hl7.at/core/r4/StructureDefinition/at-core-ext-address-additionalInformation"
* address[=].line[0].extension[=].valueString = "Barrierefreier Zugang"

* address[=].city = "St. Wolfgang"
* address[=].state = "Salzburg"
* address[=].postalCode = "5350"
* address[=].country = "AUT"

// Contact
* contact[+].telecom[+].system = #email
* contact[=].telecom[=].value = "info@amadeusspital.at"
* contact[=].telecom[=].use = #work

* contact[=].telecom[+].system = #phone
* contact[=].telecom[=].value = "+43.6138.3453446.0"
* contact[=].telecom[=].use = #home


Instance: OrganizationAmadeusSpitalInnereMedizin
InstanceOf: PGKTL3Organization
Title: "Amadeus Spital - Abteilung für Innere Medizin"
Description: "This example illustrates a sub-organization representing the Department of Internal Medicine within Amadeus Spital."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-3

* active = true
* name = "Amadeus Spital - Abteilung für Innere Medizin"

* partOf = Reference(OrganizationAmadeusSpitalEHVD)


Instance: OrganizationAmadeusSpitalKardiologie
InstanceOf: PGKTL3Organization
Title: "Amadeus Spital - Ambulanz für Kardiologie"
Description: "This example illustrates a sub-sub-organization representing the Cardiology Outpatient Clinic within the Department of Internal Medicine of Amadeus Spital."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-3

* active = true
* name = "Amadeus Spital - Ambulanz für Kardiologie"

// PGK Trust Level

* partOf = Reference(OrganizationAmadeusSpitalInnereMedizin)
