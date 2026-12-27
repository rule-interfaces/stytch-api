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

extension StytchContracts1.B2b.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reactivate: Reactivate.Interface, Sendable {
        public protocol Interface {
            func replace(
                organizationId: String,
                memberId: String,
                _ headers: StytchContracts1.B2b.Organizations.Members.Reactivate.Request.ReplaceHeaders,
                _ request: JSON
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersReactivateResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Reactivate: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Members.Reactivate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/organizations"
        \.organizationId
        "members"
        \.memberId
        "reactivate"
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Reactivate.Request.ReplaceHeaders.self)
        HTTP.Body.json(JSON.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.Reactivate {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Members.Reactivate.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Reactivate.Request.ReplaceHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Reactivate.Request.ReplaceHeaders {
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
