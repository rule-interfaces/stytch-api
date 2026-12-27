import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.Members {
    public struct MfaPhoneNumber: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.Members {
    public func mfaPhoneNumber(_ memberId: String) -> Stytch.Path.B2b.Organizations.Item.Members.MfaPhoneNumber { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.Members.MfaPhoneNumber {
    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersDeleteMFAPhoneNumberResponse {
        try await self.contract.b2b.organizations.members.mfaPhoneNumbers.delete(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.MfaPhoneNumbers.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }
}
