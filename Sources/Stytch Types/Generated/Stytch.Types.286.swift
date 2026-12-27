public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BRBACPolicyScope: Hashable, Sendable, JSON.Coded {
        public var scope: String
        public var description: String
        public var permissions: [Stytch.B2BRBACPolicyScopePermission]

        public init(scope: String, description: String, permissions: [Stytch.B2BRBACPolicyScopePermission]) {
            self.scope = scope
            self.description = description
            self.permissions = permissions
        }
    }
}
