import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b {
    public struct Totp: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b {
    public var totp: Stytch.Path.B2b.Totp { .init(contract: contract) }
}

extension Stytch.Path.B2b.Totp {
    public func create(
        organizationId: String,
        memberId: String,
        expirationMinutes: Int32? = nil,
        intermediateSessionToken: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BTOTPCreateResponse {
        try await self.contract.b2b.totp.create(
            StytchContracts1.B2b.Totp.Request.Create(
                organizationId: organizationId,
                memberId: memberId,
                expirationMinutes: expirationMinutes,
                intermediateSessionToken: intermediateSessionToken,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt
            )
        )
    }
}
