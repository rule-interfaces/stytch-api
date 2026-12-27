public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var authenticate: Stytch.Path.B2b.Passwords.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Authenticate {
    public func create(
        organizationId: String,
        emailAddress: String,
        password: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Passwords.Authenticate.Request.Create.Locale? = nil,
        intermediateSessionToken: String? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordAuthenticateResponse {
        try await self.contract.b2b.passwords.authenticate.create(
            StytchContracts1.B2b.Passwords.Authenticate.Request.Create(
                organizationId: organizationId,
                emailAddress: emailAddress,
                password: password,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                intermediateSessionToken: intermediateSessionToken,
                telemetryId: telemetryId
            )
        )
    }
}
