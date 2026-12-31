public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords.Session {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords.Session {
    public var reset: Stytch.Path.Passwords.Session.Reset { .init(contract: contract) }
}

extension Stytch.Path.Passwords.Session.Reset {
    public func create(
        password: String,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordsSessionResetResponse {
        try await self.contract.passwords.session.reset.create(
            StytchContracts2.Passwords.Session.Reset.Request.Create(
                password: password,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
