public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Otps.Email {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Otps.Email {
    public var authenticate: Stytch.Path.B2b.Otps.Email.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Otps.Email.Authenticate {
    public func create(
        organizationId: String,
        emailAddress: String,
        code: String,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        intermediateSessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        locale: StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create.Locale? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BOTPEmailAuthenticateResponse {
        try await self.contract.b2b.otps.email.authenticate.create(
            StytchContracts1.B2b.Otps.Email.Authenticate.Request.Create(
                organizationId: organizationId,
                emailAddress: emailAddress,
                code: code,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                intermediateSessionToken: intermediateSessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                locale: locale,
                telemetryId: telemetryId
            )
        )
    }
}
