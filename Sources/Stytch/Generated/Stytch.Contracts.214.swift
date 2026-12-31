public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords.ExistingPassword {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords.ExistingPassword {
    public var reset: Stytch.Path.Passwords.ExistingPassword.Reset { .init(contract: contract) }
}

extension Stytch.Path.Passwords.ExistingPassword.Reset {
    public func create(
        email: String,
        existingPassword: String,
        newPassword: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordsExistingPasswordResetResponse {
        try await self.contract.passwords.existingPassword.reset.create(
            StytchContracts2.Passwords.ExistingPassword.Reset.Request.Create(
                email: email,
                existingPassword: existingPassword,
                newPassword: newPassword,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
