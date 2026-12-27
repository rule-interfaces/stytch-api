public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExchangeAccessToken: ExchangeAccessToken.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Sessions.ExchangeAccessToken.Request.Create) async throws(Stytch.Failure) -> Stytch.SessionExchangeAccessTokenResponse
        }
    }
}

extension StytchContracts2.Sessions.ExchangeAccessToken: HTTP.Interface {}

extension StytchContracts2.Sessions.ExchangeAccessToken.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions/exchange_access_token"
        HTTP.Body.json(StytchContracts2.Sessions.ExchangeAccessToken.Request.Create.self)
    }
}

extension StytchContracts2.Sessions.ExchangeAccessToken {
    public enum Request {}
}

extension StytchContracts2.Sessions.ExchangeAccessToken.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(accessToken: String, sessionDurationMinutes: Int32? = nil, sessionCustomClaims: JSON? = nil, telemetryId: String? = nil) {
            self.accessToken = accessToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
