public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Totp {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Totp {
    public var authenticate: Stytch.Path.B2b.Totp.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Totp.Authenticate {
    public func create(
        organizationId: String,
        memberId: String,
        code: String,
        intermediateSessionToken: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        setMfaEnrollment: String? = nil,
        setDefaultMfa: Bool? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BTOTPAuthenticateResponse {
        try await self.contract.b2b.totp.authenticate.create(
            StytchContracts1.B2b.Totp.Authenticate.Request.Create(
                organizationId: organizationId,
                memberId: memberId,
                code: code,
                intermediateSessionToken: intermediateSessionToken,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                setMfaEnrollment: setMfaEnrollment,
                setDefaultMfa: setDefaultMfa,
                telemetryId: telemetryId
            )
        )
    }
}
