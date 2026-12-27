import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StytchContracts1.B2b.Sessions.Revoke.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.Sessions.Revoke.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.B2BSessionRevokeResponse
        }
    }
}

extension StytchContracts1.B2b.Sessions.Revoke: HTTP.Interface {}

extension StytchContracts1.B2b.Sessions.Revoke.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/sessions/revoke"
        HTTP.Header.record(StytchContracts1.B2b.Sessions.Revoke.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sessions.Revoke.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Sessions.Revoke {
    public enum Request {}
}

extension StytchContracts1.B2b.Sessions.Revoke.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sessions.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var memberSessionId: String?
        public var sessionToken: String?
        public var sessionJwt: String?
        public var memberId: String?

        public init(memberSessionId: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil, memberId: String? = nil) {
            self.memberSessionId = memberSessionId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.memberId = memberId
        }
    }
}

extension StytchContracts1.B2b.Sessions.Revoke.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sessions.Revoke.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Stytch-Member-Session")
        public var xStytchMemberSession: String?
        @Named("X-Stytch-Member-SessionJWT")
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}
