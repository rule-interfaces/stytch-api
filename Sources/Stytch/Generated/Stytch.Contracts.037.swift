public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item {
    public struct MemberStep: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public func member(_ memberId: String) -> Stytch.Path.B2b.Organizations.Item.MemberStep { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public func update(
        _ headers: StytchContracts1.B2b.Organizations.Members.Request.UpdateHeaders,
        _ request: StytchContracts1.B2b.Organizations.Members.Request.Update
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersUpdateResponse {
        try await self.contract.b2b.organizations.members.update(organizationId: self.organizationId, memberId: self.memberId, headers, request)
    }

    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersDeleteResponse {
        try await self.contract.b2b.organizations.members.delete(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }

    public func unlinkRetiredEmail(
        _ headers: StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmailHeaders,
        _ request: StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmail
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersUnlinkRetiredEmailResponse {
        try await self.contract.b2b.organizations.members.unlinkRetiredEmail(organizationId: self.organizationId, memberId: self.memberId, headers, request)
    }

    public func startEmailUpdate(
        _ headers: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdateHeaders,
        _ request: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersStartEmailUpdateResponse {
        try await self.contract.b2b.organizations.members.startEmailUpdate(organizationId: self.organizationId, memberId: self.memberId, headers, request)
    }
}
