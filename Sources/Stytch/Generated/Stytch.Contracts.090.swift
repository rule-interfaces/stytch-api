public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Oauth {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Oauth {
    public var authenticate: Stytch.Path.B2b.Oauth.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Oauth.Authenticate {
    public func create(
        oauthToken: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        pkceCodeVerifier: String? = nil,
        locale: StytchContracts1.B2b.Oauth.Authenticate.Request.Create.Locale? = nil,
        intermediateSessionToken: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BOAuthAuthenticateResponse {
        try await self.contract.b2b.oauth.authenticate.create(
            StytchContracts1.B2b.Oauth.Authenticate.Request.Create(
                oauthToken: oauthToken,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                pkceCodeVerifier: pkceCodeVerifier,
                locale: locale,
                intermediateSessionToken: intermediateSessionToken,
                telemetryId: telemetryId
            )
        )
    }
}
