public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Sessions {
    public struct ExchangeAccessToken: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Sessions {
    public var exchangeAccessToken: Stytch.Path.Sessions.ExchangeAccessToken { .init(contract: contract) }
}

extension Stytch.Path.Sessions.ExchangeAccessToken {
    public func create(
        accessToken: String,
        sessionDurationMinutes: Int32? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.SessionExchangeAccessTokenResponse {
        try await self.contract.sessions.exchangeAccessToken.create(
            StytchContracts2.Sessions.ExchangeAccessToken.Request.Create(
                accessToken: accessToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
