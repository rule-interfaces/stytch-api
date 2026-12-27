public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Revoke: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var revoke: Stytch.Path.B2b.Sessions.Revoke { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.Revoke {
    public func create(
        _ headers: StytchContracts1.B2b.Sessions.Revoke.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Sessions.Revoke.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionRevokeResponse {
        try await self.contract.b2b.sessions.revoke.create(headers, request)
    }
}
