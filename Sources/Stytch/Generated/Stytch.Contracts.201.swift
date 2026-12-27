public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.MagicLinks {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.MagicLinks {
    public var authenticate: Stytch.Path.MagicLinks.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.MagicLinks.Authenticate {
    public func create(
        token: String,
        attributes: Stytch.Attributes? = nil,
        options: Stytch.Options? = nil,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        codeVerifier: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.MagicAuthenticateResponse {
        try await self.contract.magicLinks.authenticate.create(
            StytchContracts2.MagicLinks.Authenticate.Request.Create(
                token: token,
                attributes: attributes,
                options: options,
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
