public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sso {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sso {
    public var authenticate: Stytch.Path.B2b.Sso.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sso.Authenticate {
    public func create(
        ssoToken: String,
        pkceCodeVerifier: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Sso.Authenticate.Request.Create.Locale? = nil,
        intermediateSessionToken: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SSOAuthenticateResponse {
        try await self.contract.b2b.sso.authenticate.create(
            StytchContracts1.B2b.Sso.Authenticate.Request.Create(
                ssoToken: ssoToken,
                pkceCodeVerifier: pkceCodeVerifier,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                intermediateSessionToken: intermediateSessionToken,
                telemetryId: telemetryId
            )
        )
    }
}
