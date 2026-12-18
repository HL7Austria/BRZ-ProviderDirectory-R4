
Profile: BRZPDEndpointPGKHubEndpoint
Parent: Endpoint
Id: pgk-hub-endpoint
Title: "PGK Hub Endpoint"
Description: "This profile defines a FHIR Endpoint resource used in the Plattform Gerichtete Kommunikation (PGK) Provider Directory to represent the URL of a Matrix homeserver. The endpoint is associated with a PGK Hub Operator through the managingOrganization element. The Endpoint resource is created as part of a defined organizational process. The URL of the Matrix homeserver is stored in the address element."

* insert PGKTrustLevel(tl-4)

* status = #active

* connectionType = https://pgk.elga.gv.at/CodeSystem/endpoint-connection-type#matrix-homeserver

* name 1..1
* name ^short = "Name of the Matrix homeserver"

* managingOrganization 1..1
* managingOrganization only Reference(BRZPDOrganizationPGKHubOperator)
* managingOrganization ^short = "PGK Hub Operator organization operating the Matrix homeserver"

* address 1..1
* address ^short = "URL of the Matrix homeserver"
* address ^definition = "The base URL of the Matrix homeserver registered in the Provider Directory."
