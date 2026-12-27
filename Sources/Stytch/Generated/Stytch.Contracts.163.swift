import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct Revoke: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Sessions {
    public var revoke: Stytch.Path.Sessions.Revoke { .init(contract: contract) }
}

extension Stytch.Path.Sessions.Revoke {
    public func create(sessionId: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.SessionRevokeResponse {
        try await self.contract.sessions.revoke.create(StytchContracts2.Sessions.Revoke.Request.Create(sessionId: sessionId, sessionToken: sessionToken, sessionJwt: sessionJwt))
    }
}
