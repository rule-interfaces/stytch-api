public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BRBACPolicy: Hashable, Sendable, JSON.Coded {
        public var roles: [Stytch.B2BRBACPolicyRole]
        public var resources: [Stytch.B2BRBACPolicyResource]
        public var scopes: [Stytch.B2BRBACPolicyScope]

        public init(roles: [Stytch.B2BRBACPolicyRole], resources: [Stytch.B2BRBACPolicyResource], scopes: [Stytch.B2BRBACPolicyScope]) {
            self.roles = roles
            self.resources = resources
            self.scopes = scopes
        }
    }
}
