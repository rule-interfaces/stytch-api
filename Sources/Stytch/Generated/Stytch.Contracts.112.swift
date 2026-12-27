public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Session {
    public struct Reset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Session {
    public var reset: Stytch.Path.B2b.Passwords.Session.Reset { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Session.Reset {
    public func create(
        organizationId: String,
        password: String,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Passwords.Session.Reset.Request.Create.Locale? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsSessionResetResponse {
        try await self.contract.b2b.passwords.session.reset.create(
            StytchContracts1.B2b.Passwords.Session.Reset.Request.Create(
                organizationId: organizationId,
                password: password,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                telemetryId: telemetryId
            )
        )
    }
}
