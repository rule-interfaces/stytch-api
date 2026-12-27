public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Webauthn {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts2.Webauthn.Authenticate.Start { get }
            func create(_ request: StytchContracts2.Webauthn.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.WebAuthnAuthenticateResponse
        }
    }
}

extension StytchContracts2.Webauthn.Authenticate: HTTP.Interface {}

extension StytchContracts2.Webauthn.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webauthn/authenticate"
        HTTP.Body.json(StytchContracts2.Webauthn.Authenticate.Request.Create.self)
    }
}

extension StytchContracts2.Webauthn.Authenticate {
    public enum Request {}
}

extension StytchContracts2.Webauthn.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicKeyCredential: String
        public var sessionToken: String?
        public var sessionDurationMinutes: Int32?
        public var sessionJwt: String?
        public var sessionCustomClaims: JSON?
        public var telemetryId: String?

        public init(
            publicKeyCredential: String,
            sessionToken: String? = nil,
            sessionDurationMinutes: Int32? = nil,
            sessionJwt: String? = nil,
            sessionCustomClaims: JSON? = nil,
            telemetryId: String? = nil
        ) {
            self.publicKeyCredential = publicKeyCredential
            self.sessionToken = sessionToken
            self.sessionDurationMinutes = sessionDurationMinutes
            self.sessionJwt = sessionJwt
            self.sessionCustomClaims = sessionCustomClaims
            self.telemetryId = telemetryId
        }
    }
}
