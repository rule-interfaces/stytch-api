public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations {
    public struct Item: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations {
    public func callAsFunction(_ organizationId: String) -> Stytch.Path.B2b.Organizations.Item { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item {
    public func get() async throws(Stytch.Failure) -> Stytch.OrganizationGetResponse { try await self.contract.b2b.organizations.get(organizationId: self.organizationId) }

    public func update(
        _ headers: StytchContracts1.B2b.Organizations.Request.UpdateHeaders,
        _ request: StytchContracts1.B2b.Organizations.Request.Update
    ) async throws(Stytch.Failure) -> Stytch.OrganizationUpdateResponse {
        try await self.contract.b2b.organizations.update(organizationId: self.organizationId, headers, request)
    }

    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationDeleteResponse {
        try await self.contract.b2b.organizations.delete(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Organizations.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
