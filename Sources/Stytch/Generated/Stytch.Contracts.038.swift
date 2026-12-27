public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public struct Reactivate: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public var reactivate: Stytch.Path.B2b.Organizations.Item.MemberStep.Reactivate { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep.Reactivate {
    public func replace(
        _ headers: StytchContracts1.B2b.Organizations.Members.Reactivate.Request.ReplaceHeaders,
        _ request: JSON
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersReactivateResponse {
        try await self.contract.b2b.organizations.members.reactivate.replace(organizationId: self.organizationId, memberId: self.memberId, headers, request)
    }
}
