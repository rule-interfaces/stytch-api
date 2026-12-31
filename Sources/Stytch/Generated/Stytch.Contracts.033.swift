import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.Members {
    public struct Password: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberPasswordId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.Members {
    public func password(_ memberPasswordId: String) -> Stytch.Path.B2b.Organizations.Item.Members.Password {
        .init(contract: contract, organizationId: organizationId, memberPasswordId: memberPasswordId)
    }
}

extension Stytch.Path.B2b.Organizations.Item.Members.Password {
    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersDeletePasswordResponse {
        try await self.contract.b2b.organizations.members.passwords.delete(
            organizationId: self.organizationId,
            memberPasswordId: self.memberPasswordId,
            StytchContracts1.B2b.Organizations.Members.Passwords.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
