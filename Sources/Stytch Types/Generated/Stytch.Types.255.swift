public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumerRBACPolicy: Hashable, Sendable, JSON.Coded {
        public var roles: [Stytch.ConsumerRBACPolicyRole]
        public var resources: [Stytch.ConsumerRBACPolicyResource]
        public var scopes: [Stytch.ConsumerRBACPolicyScope]

        public init(roles: [Stytch.ConsumerRBACPolicyRole], resources: [Stytch.ConsumerRBACPolicyResource], scopes: [Stytch.ConsumerRBACPolicyScope]) {
            self.roles = roles
            self.resources = resources
            self.scopes = scopes
        }
    }
}
