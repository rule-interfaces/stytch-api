public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var authenticate: Stytch.Path.B2b.Sessions.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.Authenticate {
    public func create(
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        authorizationCheck: Stytch.B2BSessionAuthorizationCheck? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionAuthenticateResponse {
        try await self.contract.b2b.sessions.authenticate.create(
            StytchContracts1.B2b.Sessions.Authenticate.Request.Create(
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                authorizationCheck: authorizationCheck
            )
        )
    }
}
