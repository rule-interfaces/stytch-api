public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Webauthn {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Webauthn {
    public var authenticate: Stytch.Path.Webauthn.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Webauthn.Authenticate {
    public func create(
        publicKeyCredential: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.WebAuthnAuthenticateResponse {
        try await self.contract.webauthn.authenticate.create(
            StytchContracts2.Webauthn.Authenticate.Request.Create(
                publicKeyCredential: publicKeyCredential,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
