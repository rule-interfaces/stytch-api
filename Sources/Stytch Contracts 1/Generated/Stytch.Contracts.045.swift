public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Sessions.Migrate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BSessionMigrateResponse
        }
    }
}

extension StytchContracts1.B2b.Sessions.Migrate: HTTP.Interface {}

extension StytchContracts1.B2b.Sessions.Migrate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/sessions/migrate"
        HTTP.Body.json(StytchContracts1.B2b.Sessions.Migrate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Sessions.Migrate {
    public enum Request {}
}

extension StytchContracts1.B2b.Sessions.Migrate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sessionToken: String
        public var organizationId: String
        public var sessionDurationMinutes: Int32?
        public var sessionCustomClaims: JSON?

        public init(sessionToken: String, organizationId: String, sessionDurationMinutes: Int32? = nil, sessionCustomClaims: JSON? = nil) {
            self.sessionToken = sessionToken
            self.organizationId = organizationId
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionCustomClaims = sessionCustomClaims
        }
    }
}
