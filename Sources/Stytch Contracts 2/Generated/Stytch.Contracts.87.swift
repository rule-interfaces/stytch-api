public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Totps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Totps.Recover.Request.Create) async throws(Stytch.Failure) -> Stytch.TOTPRecoverResponse
        }
    }
}

extension StytchContracts2.Totps.Recover: HTTP.Interface {}

extension StytchContracts2.Totps.Recover.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/totps/recover"
        HTTP.Body.json(StytchContracts2.Totps.Recover.Request.Create.self)
    }
}

extension StytchContracts2.Totps.Recover {
    public enum Request {}
}

extension StytchContracts2.Totps.Recover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var recoveryCode: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(
            userId: String,
            recoveryCode: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            telemetryId: String? = nil
        ) {
            self.userId = userId
            self.recoveryCode = recoveryCode
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
