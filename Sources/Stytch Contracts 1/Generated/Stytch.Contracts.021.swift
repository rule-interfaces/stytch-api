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

extension StytchContracts1.B2b.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: StytchContracts1.B2b.Organizations.Members.Search.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.Organizations.Members.Search.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersSearchResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Search: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Members.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/organizations/members/search"
        HTTP.Header.record(StytchContracts1.B2b.Organizations.Members.Search.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Organizations.Members.Search.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Organizations.Members.Search {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.Members.Search.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationIds: [String]
        public var cursor: String?
        public var limit: Int32?
        public var query: Stytch.SearchQuery?

        public init(organizationIds: [String], cursor: String? = nil, limit: Int32? = nil, query: Stytch.SearchQuery? = nil) {
            self.organizationIds = organizationIds
            self.cursor = cursor
            self.limit = limit
            self.query = query
        }
    }
}

extension StytchContracts1.B2b.Organizations.Members.Search.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.Members.Search.Request.CreateHeaders {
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
