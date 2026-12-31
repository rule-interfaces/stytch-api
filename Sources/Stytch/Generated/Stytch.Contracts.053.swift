import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Sessions: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var sessions: Stytch.Path.B2b.Sessions { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions {
    public func get(organizationId: String, memberId: String) async throws(Stytch.Failure) -> Stytch.B2BSessionGetResponse {
        try await self.contract.b2b.sessions.get(StytchContracts1.B2b.Sessions.Request.GetQuery(organizationId: organizationId, memberId: memberId))
    }
}
