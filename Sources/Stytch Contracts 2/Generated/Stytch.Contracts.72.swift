public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Otps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Otps.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.OTPAuthenticateResponse
        }
    }
}

extension StytchContracts2.Otps.Authenticate: HTTP.Interface {}

extension StytchContracts2.Otps.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/otps/authenticate"
        HTTP.Body.json(StytchContracts2.Otps.Authenticate.Request.Create.self)
    }
}

extension StytchContracts2.Otps.Authenticate {
    public enum Request {}
}

extension StytchContracts2.Otps.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var methodId: String
        public var code: String
        public var attributes: Stytch.Attributes?
        public var options: Stytch.Options?
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(
            methodId: String,
            code: String,
            attributes: Stytch.Attributes? = nil,
            options: Stytch.Options? = nil,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            telemetryId: String? = nil
        ) {
            self.methodId = methodId
            self.code = code
            self.attributes = attributes
            self.options = options
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
