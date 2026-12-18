//TODO: gibt es auch ein TL3 Healthcare Service?
//derzeit nicht; derzeit auch nicht tl3 practitioner roles bis sie gebraucht werden
Profile: PGKHealthcareService
//TODO: ab STU3 AT Core auf diese Ressource verweisen
Parent: HealthcareService
Id: pgk-healthcare-service
Title: "PGK Healthcare Service"
Description: "TBD"

* insert PGKTrustLevel(tl-2)
* providedBy only Reference(PGKTL3Organization or PGKHubRegisteredOrganization)
* providedBy 1..1
//TBD: Matrix * category 1..1
* type 0..0
* specialty 0..0
* location 0..0
* name 1..1
* comment 0..0
* extraDetails 0..0
* photo 0..0
* telecom 1..1
* telecom.value 1..1
//TBD * telecom.system = "matrix"
* coverageArea 0..0
* serviceProvisionCode 0..0
* eligibility 0..0
* program 0..0
//TBD ggf. für Bot* characteristic
* communication 0..0
* referralMethod 0..0
* appointmentRequired 0..0
* availableTime 0..0
* notAvailable 0..0
* availabilityExceptions 0..0
* endpoint 0..0