public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Otps {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Otps {
    public var authenticate: Stytch.Path.Otps.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.Otps.Authenticate {
    public func create(
        methodId: String,
        code: String,
        attributes: Stytch.Attributes? = nil,
        options: Stytch.Options? = nil,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OTPAuthenticateResponse {
        try await self.contract.otps.authenticate.create(
            StytchContracts2.Otps.Authenticate.Request.Create(
                methodId: methodId,
                code: code,
                attributes: attributes,
                options: options,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
