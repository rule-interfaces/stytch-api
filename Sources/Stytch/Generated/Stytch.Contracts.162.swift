public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Sessions {
    public var authenticate: Stytch.Path.Sessions.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Sessions.Authenticate {
    public func create(
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        authorizationCheck: Stytch.SessionAuthorizationCheck? = nil
    ) async throws(Stytch.Failure) -> Stytch.SessionAuthenticateResponse {
        try await self.contract.sessions.authenticate.create(
            StytchContracts2.Sessions.Authenticate.Request.Create(
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                authorizationCheck: authorizationCheck
            )
        )
    }
}
