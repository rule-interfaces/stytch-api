import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct Sessions: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var sessions: Stytch.Path.Sessions { .init(contract: contract) }
}

extension Stytch.Path.Sessions {
    public func get(userId: String) async throws(Stytch.Failure) -> Stytch.SessionGetResponse { try await self.contract.sessions.get(StytchContracts2.Sessions.Request.GetQuery(userId: userId)) }
}
