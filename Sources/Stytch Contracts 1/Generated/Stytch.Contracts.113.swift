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

extension StytchContracts1.B2b.Sso.External {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func update(
                organizationId: String,
                connectionId: String,
                _ headers: StytchContracts1.B2b.Sso.External.Connections.Request.UpdateHeaders,
                _ request: StytchContracts1.B2b.Sso.External.Connections.Request.Update
            ) async throws(Stytch.Failure) -> Stytch.SSOExternalUpdateConnectionResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.External.Connections: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.External.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/sso/external"
        \.organizationId
        "connections"
        \.connectionId
        HTTP.Header.record(StytchContracts1.B2b.Sso.External.Connections.Request.UpdateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sso.External.Connections.Request.Update.self)
    }
}

extension StytchContracts1.B2b.Sso.External.Connections {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.External.Connections.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.External.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var externalConnectionImplicitRoleAssignments: [Stytch.ConnectionImplicitRoleAssignment]?
        public var externalGroupImplicitRoleAssignments: [Stytch.GroupImplicitRoleAssignment]?

        public init(
            displayName: String? = nil,
            externalConnectionImplicitRoleAssignments: [Stytch.ConnectionImplicitRoleAssignment]? = nil,
            externalGroupImplicitRoleAssignments: [Stytch.GroupImplicitRoleAssignment]? = nil
        ) {
            self.displayName = displayName
            self.externalConnectionImplicitRoleAssignments = externalConnectionImplicitRoleAssignments
            self.externalGroupImplicitRoleAssignments = externalGroupImplicitRoleAssignments
        }
    }
}

extension StytchContracts1.B2b.Sso.External.Connections.Request.UpdateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.External.Connections.Request.UpdateHeaders {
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
