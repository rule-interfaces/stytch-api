public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Rbac {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Stytch.Failure) -> Stytch.B2BRBACPolicyResponse
        }
    }
}

extension StytchContracts1.B2b.Rbac.Policy: HTTP.Interface {}

extension StytchContracts1.B2b.Rbac.Policy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/rbac/policy"
    }
}
