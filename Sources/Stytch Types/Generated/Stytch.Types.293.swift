public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumerRBACPolicyScope: Hashable, Sendable, JSON.Coded {
        public var scope: String
        public var description: String
        public var permissions: [Stytch.ConsumerRBACPolicyScopePermission]

        public init(scope: String, description: String, permissions: [Stytch.ConsumerRBACPolicyScopePermission]) {
            self.scope = scope
            self.description = description
            self.permissions = permissions
        }
    }
}
