public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Oauth.Discovery {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Oauth.Discovery {
    public var authenticate: Stytch.Path.B2b.Oauth.Discovery.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Oauth.Discovery.Authenticate {
    public func create(
        discoveryOauthToken: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        pkceCodeVerifier: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BOAuthDiscoveryAuthenticateResponse {
        try await self.contract.b2b.oauth.discovery.authenticate.create(
            StytchContracts1.B2b.Oauth.Discovery.Authenticate.Request.Create(
                discoveryOauthToken: discoveryOauthToken,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                pkceCodeVerifier: pkceCodeVerifier
            )
        )
    }
}
