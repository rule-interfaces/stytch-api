public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Oauth {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Oauth {
    public var authenticate: Stytch.Path.Oauth.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Oauth.Authenticate {
    public func create(
        token: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        codeVerifier: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OAuthAuthenticateResponse {
        try await self.contract.oauth.authenticate.create(
            StytchContracts2.Oauth.Authenticate.Request.Create(
                token: token,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                codeVerifier: codeVerifier,
                telemetryId: telemetryId
            )
        )
    }
}
