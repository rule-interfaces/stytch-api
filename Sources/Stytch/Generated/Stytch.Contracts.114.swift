public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.ExistingPassword {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.ExistingPassword {
    public var reset: Stytch.Path.B2b.Passwords.ExistingPassword.Reset { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.ExistingPassword.Reset {
    public func create(
        emailAddress: String,
        existingPassword: String,
        newPassword: String,
        organizationId: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create.Locale? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsExistingPasswordResetResponse {
        try await self.contract.b2b.passwords.existingPassword.reset.create(
            StytchContracts1.B2b.Passwords.ExistingPassword.Reset.Request.Create(
                emailAddress: emailAddress,
                existingPassword: existingPassword,
                newPassword: newPassword,
                organizationId: organizationId,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                telemetryId: telemetryId
            )
        )
    }
}
