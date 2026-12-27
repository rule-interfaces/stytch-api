public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Rbac {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String) async throws(Stytch.Failure) -> Stytch.B2BRBACOrganizationsGetOrgPolicyResponse
            func replace(organizationId: String, _ request: StytchContracts1.B2b.Rbac.Organizations.Request.Replace) async throws(Stytch.Failure) -> Stytch.B2BRBACOrganizationsSetOrgPolicyResponse
        }
    }
}

extension StytchContracts1.B2b.Rbac.Organizations: HTTP.Interface {}

extension StytchContracts1.B2b.Rbac.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/rbac/organizations"
        \.organizationId
    }
}

extension StytchContracts1.B2b.Rbac.Organizations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/b2b/rbac/organizations"
        \.organizationId
        HTTP.Body.json(StytchContracts1.B2b.Rbac.Organizations.Request.Replace.self)
    }
}

extension StytchContracts1.B2b.Rbac.Organizations {
    public enum Request {}
}

extension StytchContracts1.B2b.Rbac.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var orgPolicy: Stytch.OrgPolicy

        public init(orgPolicy: Stytch.OrgPolicy) {
            self.orgPolicy = orgPolicy
        }
    }
}
