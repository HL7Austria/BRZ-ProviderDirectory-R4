//Delegation of Organizational Authority

//An OrganizationAffiliation MAY be used to formally declare that an Organization is authorized to manage directory information on behalf of another Organization.

//Such an affiliation SHALL be established or confirmed by a trusted authority and SHALL specify the scope of the delegated authority.

//An active OrganizationAffiliation associated with a top-level Organization SHALL extend its declared authority to that Organization and all its direct and indirect descendants in the Organization.partOf hierarchy.

//The affiliation represents a formal declaration of delegated authority and does not prescribe how this authority is evaluated, enforced, or technically implemented by the eHVD.

Profile: PGKHubAffiliation
Parent: OrganizationAffiliation
Id: pgk-hub-affiliation
Title: "PGK Hub Affiliation"
Description: "This profile defines the requirements for a FHIR OrganizationAffiliation representing the relationship between a PGK Hub operator and a healthcare organization. The PGK Hub operator is referenced through the organization element, while the healthcare organization is referenced through the participatingOrganization element."

* insert PGKTrustLevel(tl-2)

* active 1..1
* active ^short = "Whether the hub relationship is active"
* ^purpose = """
  Delegation of Organizational Authority

  An OrganizationAffiliation MAY be used to formally declare that an Organization is authorized to manage directory information on behalf of another Organization.

  Such an affiliation SHALL be established or confirmed by a trusted authority (PGK Leitstelle).

  An active OrganizationAffiliation associated with a top-level Organization SHALL extend its declared authority to that Organization and all its direct and indirect descendants in the Organization.partOf hierarchy.

  The affiliation represents a formal declaration of delegated authority and does not prescribe how this authority is evaluated, enforced, or technically implemented.
  """

* organization 1..1
* organization only Reference(BRZPDOrganizationPGKHubOperator)
* organization ^short = "PGK Hub operator"
* organization ^definition = "Reference to the organization operating the PGK Hub through which the participating healthcare organization accesses PGK communication services. The hub may be operated by the healthcare organization itself or by an external provider."

* participatingOrganization 1..1
* participatingOrganization only Reference(PGKTL3Organization or PGKHubRegisteredOrganization)
* participatingOrganization ^short = "PGK healthcare organization"
* participatingOrganization ^definition = "Reference to the healthcare organization participating in PGK communication services through the associated PGK Hub, regardless of whether the hub is operated internally or by an external provider."

* period ^short = "Validity period of the customer relationship"

* code 1..1
* code = https://pgk.elga.gv.at/CodeSystem/organization-affiliation-code#hub-participant