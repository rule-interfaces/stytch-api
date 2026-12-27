import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Rbac {
    public struct Organization: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Rbac {
    public func organization(_ organizationId: String) -> Stytch.Path.B2b.Rbac.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Rbac.Organization {
    public func get() async throws(Stytch.Failure) -> Stytch.B2BRBACOrganizationsGetOrgPolicyResponse { try await self.contract.b2b.rbac.organizations.get(organizationId: self.organizationId) }

    public func replace(orgPolicy: Stytch.OrgPolicy) async throws(Stytch.Failure) -> Stytch.B2BRBACOrganizationsSetOrgPolicyResponse {
        try await self.contract.b2b.rbac.organizations.replace(organizationId: self.organizationId, StytchContracts1.B2b.Rbac.Organizations.Request.Replace(orgPolicy: orgPolicy))
    }
}
