Profile: eHVDPractitioner
Parent: HL7ATCorePractitioner
Id: ehvd-practitioner
Title: "eHVD Practitioner"
Description: "TBD"

* identifier[GDA-OID] 1..1
//TODO: delete once this change is in AT Core STU3
* identifier[VPNR] 1..1
* active 1..1
* name 1..1
//the private address of a practitioner is only relevant for e.g. payroll purposes, not for the eHVD.
* address 0..0