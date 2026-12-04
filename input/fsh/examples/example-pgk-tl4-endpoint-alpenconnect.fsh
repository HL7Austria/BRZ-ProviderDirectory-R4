Instance: EndpointAlpenConnectPGKHub
InstanceOf: BRZPDEndpointPGKHubEndpoint
Title: "AlpenConnect PGK Hub Endpoint"
Description: "This example illustrates a Matrix homeserver endpoint associated with the fictional PGK Hub Operator organization AlpenConnect Services GmbH. The endpoint has Trust Level 4."
Usage: #example

* meta.security[pgkTrustLevel].code = #tl-4

* status = #active

* connectionType = https://pgk.elga.gv.at/CodeSystem/endpoint-connection-type#matrix-homeserver

* name = "AlpenConnect Matrix Homeserver"

* managingOrganization = Reference(OrganizationAlpenConnectServicesGmbH)

* payloadType = http://terminology.hl7.org/CodeSystem/endpoint-payload-type#any
* address = "https://matrix.alpenconnect.example"