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

extension StytchContracts1.B2b.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct External: External.Interface, Sendable {
        public protocol Interface {
            var connections: StytchContracts1.B2b.Sso.External.Connections { get }
            func create(
                organizationId: String,
                _ headers: StytchContracts1.B2b.Sso.External.Request.CreateHeaders,
                _ request: StytchContracts1.B2b.Sso.External.Request.Create
            ) async throws(Stytch.Failure) -> Stytch.SSOExternalCreateConnectionResponse
        }
    }
}

extension StytchContracts1.B2b.Sso.External: HTTP.Interface {}

extension StytchContracts1.B2b.Sso.External.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/sso/external"
        \.organizationId
        HTTP.Header.record(StytchContracts1.B2b.Sso.External.Request.CreateHeaders.self)
        HTTP.Body.json(StytchContracts1.B2b.Sso.External.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Sso.External {
    public enum Request {}
}

extension StytchContracts1.B2b.Sso.External.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xStytchMemberSession: String?
        public var xStytchMemberSessionJwt: String?

        public init(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) {
            self.xStytchMemberSession = xStytchMemberSession
            self.xStytchMemberSessionJwt = xStytchMemberSessionJwt
        }
    }
}

extension StytchContracts1.B2b.Sso.External.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalOrganizationId: String
        public var externalConnectionId: String
        public var displayName: String?
        public var connectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]?
        public var groupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]?

        public init(
            externalOrganizationId: String,
            externalConnectionId: String,
            displayName: String? = nil,
            connectionImplicitRoleAssignments: [Stytch.SAMLConnectionImplicitRoleAssignment]? = nil,
            groupImplicitRoleAssignments: [Stytch.SAMLGroupImplicitRoleAssignment]? = nil
        ) {
            self.externalOrganizationId = externalOrganizationId
            self.externalConnectionId = externalConnectionId
            self.displayName = displayName
            self.connectionImplicitRoleAssignments = connectionImplicitRoleAssignments
            self.groupImplicitRoleAssignments = groupImplicitRoleAssignments
        }
    }
}

extension StytchContracts1.B2b.Sso.External.Request.CreateHeaders {
    public static var names: [String] { ["X-Stytch-Member-Session", "X-Stytch-Member-SessionJWT"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xStytchMemberSession: values.xStytchMemberSession, xStytchMemberSessionJwt: values.xStytchMemberSessionJwt)
    }

    public var values: Values { .init(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension StytchContracts1.B2b.Sso.External.Request.CreateHeaders {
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
