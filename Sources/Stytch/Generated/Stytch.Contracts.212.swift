public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords.Email {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords.Email {
    public var reset: Stytch.Path.Passwords.Email.Reset { .init(contract: contract) }
}

extension Stytch.Path.Passwords.Email.Reset {
    public func create(
        token: String,
        password: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        codeVerifier: String? = nil,
        sessionCustomClaims: JSON? = nil,
        attributes: Stytch.Attributes? = nil,
        options: Stytch.Options? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordsEmailResetResponse {
        try await self.contract.passwords.email.reset.create(
            StytchContracts2.Passwords.Email.Reset.Request.Create(
                token: token,
                password: password,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                codeVerifier: codeVerifier,
                sessionCustomClaims: sessionCustomClaims,
                attributes: attributes,
                options: options,
                telemetryId: telemetryId
            )
        )
    }
}
