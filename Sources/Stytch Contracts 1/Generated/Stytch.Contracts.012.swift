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

extension StytchContracts1.B2b.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connection: Connection.Interface, Sendable {
        public protocol Interface {
            var rotate: StytchContracts1.B2b.Scim.Connection.Rotate { get }
            func groups(
                organizationId: String,
                connectionId: String,
                _ query: StytchContracts1.B2b.Scim.Connection.Request.GroupsQuery,
                _ headers: StytchContracts1.B2b.Scim.Connection.Request.GroupsHeaders
            ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionGetGroupsResponse
            func update(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Scim.Connection.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Scim.Connection.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionUpdateResponse
            func delete(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Scim.Connection.Request.DeleteHeaders
            ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionDeleteResponse
            func get(organizationId: String, _ headers: StytchContracts1.B2b.Scim.Connection.Request.GetHeaders) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionGetResponse
            func create(
                organizationId: String,
                _ headers: StytchContracts1.B2b.Scim.Connection.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.Scim.Connection.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.B2BSCIMConnectionCreateResponse
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection: HTTP.Interface {}

extension StytchContracts1.B2b.Scim.Connection.Groups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/scim"
        \.organizationId
        "connection"
        \.connectionId
        HTTP.Query.form(StytchContracts1.B2b.Scim.Connection.Request.GroupsQuery.self)
        HTTP.Header.record(StytchContracts1.B2b.Scim.Connection.Request.GroupsHeaders.self)
    }
}

extension StytchContracts1.B2b.Scim.Connection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/scim"
        \.organizationId
        "connection"
        \.connectionId
        HTTP.Header.record(StytchContracts1.B2b.Scim.Connection.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Scim.Connection.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Scim.Connection.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/b2b/scim"
        \.organizationId
        "connection"
        \.connectionId
        HTTP.Header.record(StytchContracts1.B2b.Scim.Connection.Request.DeleteHeaders.self)
    }
}

extension StytchContracts1.B2b.Scim.Connection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/scim"
        \.organizationId
        "connection"
        HTTP.Header.record(StytchContracts1.B2b.Scim.Connection.Request.GetHeaders.self)
    }
}

extension StytchContracts1.B2b.Scim.Connection.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/scim"
        \.organizationId
        "connection"
        HTTP.Header.record(StytchContracts1.B2b.Scim.Connection.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Scim.Connection.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Scim.Connection {
    public enum Request {}
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GroupsQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    public struct GroupsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var identityProvider: StytchContracts1.B2b.Scim.Connection.Request.Update.IdentityProvider?
        public var scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments]?

        public init(
            displayName: String? = nil,
            identityProvider: StytchContracts1.B2b.Scim.Connection.Request.Update.IdentityProvider? = nil,
            scimGroupImplicitRoleAssignments: [Stytch.SCIMGroupImplicitRoleAssignments]? = nil
        ) {
            self.displayName = displayName
            self.identityProvider = identityProvider
            self.scimGroupImplicitRoleAssignments = scimGroupImplicitRoleAssignments
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var identityProvider: StytchContracts1.B2b.Scim.Connection.Request.Create.IdentityProvider?

        public init(displayName: String? = nil, identityProvider: StytchContracts1.B2b.Scim.Connection.Request.Create.IdentityProvider? = nil) {
            self.displayName = displayName
            self.identityProvider = identityProvider
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request.GroupsHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Scim.Connection.Request.GroupsHeaders {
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

extension StytchContracts1.B2b.Scim.Connection.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Scim.Connection.Request.UpdateHeaders {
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

extension StytchContracts1.B2b.Scim.Connection.Request.Update.IdentityProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic": .generic
            case "okta": .okta
            case "microsoft-entra": .microsoftEntra
            case "cyberark": .cyberark
            case "jumpcloud": .jumpcloud
            case "onelogin": .onelogin
            case "pingfederate": .pingfederate
            case "rippling": .rippling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generic: "generic"
        case .okta: "okta"
        case .microsoftEntra: "microsoft-entra"
        case .cyberark: "cyberark"
        case .jumpcloud: "jumpcloud"
        case .onelogin: "onelogin"
        case .pingfederate: "pingfederate"
        case .rippling: "rippling"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request.Update {
    public enum IdentityProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generic
        case okta
        case microsoftEntra
        case cyberark
        case jumpcloud
        case onelogin
        case pingfederate
        case rippling
        case other(String)
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request.DeleteHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Scim.Connection.Request.DeleteHeaders {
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

extension StytchContracts1.B2b.Scim.Connection.Request.GetHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Scim.Connection.Request.GetHeaders {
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

extension StytchContracts1.B2b.Scim.Connection.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Scim.Connection.Request.CreateHeaders {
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

extension StytchContracts1.B2b.Scim.Connection.Request.Create.IdentityProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic": .generic
            case "okta": .okta
            case "microsoft-entra": .microsoftEntra
            case "cyberark": .cyberark
            case "jumpcloud": .jumpcloud
            case "onelogin": .onelogin
            case "pingfederate": .pingfederate
            case "rippling": .rippling
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generic: "generic"
        case .okta: "okta"
        case .microsoftEntra: "microsoft-entra"
        case .cyberark: "cyberark"
        case .jumpcloud: "jumpcloud"
        case .onelogin: "onelogin"
        case .pingfederate: "pingfederate"
        case .rippling: "rippling"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Request.Create {
    public enum IdentityProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generic
        case okta
        case microsoftEntra
        case cyberark
        case jumpcloud
        case onelogin
        case pingfederate
        case rippling
        case other(String)
    }
}
