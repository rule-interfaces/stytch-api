public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct Passwords: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var passwords: Stytch.Path.Passwords { .init(contract: contract) }
}

extension Stytch.Path.Passwords {
    public func create(
        email: String,
        password: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        name: Stytch.Name? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordCreateResponse {
        try await self.contract.passwords.create(
            StytchContracts2.Passwords.Request.Create(
                email: email,
                password: password,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                name: name,
                telemetryId: telemetryId
            )
        )
    }
}
