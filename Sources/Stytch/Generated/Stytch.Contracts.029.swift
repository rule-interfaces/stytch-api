public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct Members: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public var members: Stytch.Path.B2b.Organizations.Item.Members { .init(contract: contract, organizationId: organizationId) }
}

extension Stytch.Path.B2b.Organizations.Item.Members {
    public func create(
        emailAddress: String,
        name: String? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        createMemberAsPending: Bool? = nil,
        isBreakglass: Bool? = nil,
        mfaPhoneNumber: String? = nil,
        mfaEnrolled: Bool? = nil,
        roles: [String]? = nil,
        externalId: String? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersCreateResponse {
        try await self.contract.b2b.organizations.members.create(
            organizationId: self.organizationId,
            StytchContracts1.B2b.Organizations.Members.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Organizations.Members.Request.Create(
                emailAddress: emailAddress,
                name: name,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                createMemberAsPending: createMemberAsPending,
                isBreakglass: isBreakglass,
                mfaPhoneNumber: mfaPhoneNumber,
                mfaEnrolled: mfaEnrolled,
                roles: roles,
                externalId: externalId
            )
        )
    }
}
