public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Webauthn {
    public struct Register: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Webauthn {
    public var register: Stytch.Path.Webauthn.Register { .init(contract: contract) }
}

extension Stytch.Path.Webauthn.Register {
    public func create(
        userId: String,
        publicKeyCredential: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.WebAuthnRegisterResponse {
        try await self.contract.webauthn.register.create(
            StytchContracts2.Webauthn.Register.Request.Create(
                userId: userId,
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
