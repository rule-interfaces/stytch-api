public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks {
    public var authenticate: Stytch.Path.B2b.MagicLinks.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.MagicLinks.Authenticate {
    public func create(
        magicLinksToken: String,
        pkceCodeVerifier: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create.Locale? = nil,
        intermediateSessionToken: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BMagicAuthenticateResponse {
        try await self.contract.b2b.magicLinks.authenticate.create(
            StytchContracts1.B2b.MagicLinks.Authenticate.Request.Create(
                magicLinksToken: magicLinksToken,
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
