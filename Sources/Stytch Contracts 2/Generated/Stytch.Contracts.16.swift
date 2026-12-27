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
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Sessions.Migrate.Request.Create) async throws(Stytch.Failure) -> Stytch.SessionMigrateResponse
        }
    }
}

extension StytchContracts2.Sessions.Migrate: HTTP.Interface {}

extension StytchContracts2.Sessions.Migrate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions/migrate"
        HTTP.Body.json(StytchContracts2.Sessions.Migrate.Request.Create.self)
    }
}

extension StytchContracts2.Sessions.Migrate {
    public enum Request {}
}

extension StytchContracts2.Sessions.Migrate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sessionToken: String
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(sessionToken: String, sessionDurationMinutes: Int32? = nil, sessionCustomClaims: JSON? = nil, telemetryId: String? = nil) {
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
