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
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedApps: ConnectedApps.Interface, Sendable {
        public protocol Interface {
            func get(
                organizationId: String,
                _ headers: StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdHeaders
            ) async throws(Stytch.Failure) -> Stytch.OrganizationConnectedAppsResponse
            func get(
                organizationId: String,
                connectedAppId: String,
                _ headers: StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdConnectedAppIdHeaders
            ) async throws(Stytch.Failure) -> Stytch.OrganizationGetConnectedAppResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.ConnectedApps.GetOrganizationIdHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
        "connected_apps"
        HTTP.Header.record(StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdHeaders.self)
    }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps.GetOrganizationIdConnectedAppId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
        "connected_apps"
        \.connectedAppId
        HTTP.Header.record(StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdConnectedAppIdHeaders.self)
    }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps {
    public enum Request {}
}

extension StytchContracts1.B2b.Organizations.ConnectedApps.Request {
    public struct GetOrganizationIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps.Request {
    public struct GetOrganizationIdConnectedAppIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdHeaders {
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

extension StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdConnectedAppIdHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Organizations.ConnectedApps.Request.GetOrganizationIdConnectedAppIdHeaders {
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
