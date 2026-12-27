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

extension StytchContracts1.B2b.Sso.Saml.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            func update(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.SSOSAMLUpdateByURLResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/sso/saml"
        \.organizationId
        "connections"
        \.connectionId
        "url"
        HTTP.Header.record(StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadataUrl: String

        public init(metadataUrl: String) {
            self.metadataUrl = metadataUrl
        }
    }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.Saml.Connections.Url.Request.UpdateHeaders {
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
