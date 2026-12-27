public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Sessions {
    public struct ExchangeAccessToken: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Sessions {
    public var exchangeAccessToken: Stytch.Path.B2b.Sessions.ExchangeAccessToken { .init(contract: contract) }
}

extension Stytch.Path.B2b.Sessions.ExchangeAccessToken {
    public func create(
        accessToken: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BSessionExchangeAccessTokenResponse {
        try await self.contract.b2b.sessions.exchangeAccessToken.create(
            StytchContracts1.B2b.Sessions.ExchangeAccessToken.Request.Create(
                accessToken: accessToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
