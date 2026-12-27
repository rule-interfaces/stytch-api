public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Totp: Totp.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.Totp.Authenticate { get }
            var migrate: StytchContracts1.B2b.Totp.Migrate { get }
            func create(_ request: StytchContracts1.B2b.Totp.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BTOTPCreateResponse
        }
    }
}

extension StytchContracts1.B2b.Totp: HTTP.Interface {}

extension StytchContracts1.B2b.Totp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/totp"
        HTTP.Body.json(StytchContracts1.B2b.Totp.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Totp {
    public enum Request {}
}

extension StytchContracts1.B2b.Totp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var memberId: String
        public var expirationMinutes: Int32?
        public var intermediateSessionToken: String?
        public var sessionToken: String?
        public var sessionJwt: String?

        public init(organizationId: String, memberId: String, expirationMinutes: Int32? = nil, intermediateSessionToken: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) {
            self.organizationId = organizationId
            self.memberId = memberId
            self.expirationMinutes = expirationMinutes
            self.intermediateSessionToken = intermediateSessionToken
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
        }
    }
}
