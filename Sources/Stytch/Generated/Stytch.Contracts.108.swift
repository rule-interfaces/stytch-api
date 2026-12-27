public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Email {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Email {
    public var reset: Stytch.Path.B2b.Passwords.Email.Reset { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Email.Reset {
    public func create(
        passwordResetToken: String,
        password: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        codeVerifier: String? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Passwords.Email.Reset.Request.Create.Locale? = nil,
        intermediateSessionToken: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsEmailResetResponse {
        try await self.contract.b2b.passwords.email.reset.create(
            StytchContracts1.B2b.Passwords.Email.Reset.Request.Create(
                passwordResetToken: passwordResetToken,
                password: password,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                codeVerifier: codeVerifier,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                intermediateSessionToken: intermediateSessionToken,
                telemetryId: telemetryId
            )
        )
    }
}
