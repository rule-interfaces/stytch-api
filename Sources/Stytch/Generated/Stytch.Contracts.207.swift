public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords {
    public var authenticate: Stytch.Path.Passwords.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Passwords.Authenticate {
    public func create(
        email: String,
        password: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordAuthenticateResponse {
        try await self.contract.passwords.authenticate.create(
            StytchContracts2.Passwords.Authenticate.Request.Create(
                email: email,
                password: password,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
