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
public import Stytch_Types

extension StytchContracts1.B2b.Scim.Connection.Rotate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Complete: Complete.Interface, Sendable {
        public protocol Interface {
            func create(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Request.CreateHeaders,
                _ request: JSON
            ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionRotateCompleteResponse
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Rotate.Complete: HTTP.Interface {}

extension StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/scim"
        \.organizationId
        "connection"
        \.connectionId
        "rotate/complete"
        HTTP.Header.record(StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Request.CreateHeaders.self)
        HTTP.Body.json(JSON.self)
    }
}

extension StytchContracts1.B2b.Scim.Connection.Rotate.Complete {
    public enum Request {}
}

extension StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Scim.Connection.Rotate.Complete.Request.CreateHeaders {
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
