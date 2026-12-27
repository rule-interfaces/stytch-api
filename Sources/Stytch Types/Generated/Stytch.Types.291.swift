public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumerRBACPolicyRole: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var description: String
        public var permissions: [Stytch.ConsumerRBACPolicyRolePermission]

        public init(roleId: String, description: String, permissions: [Stytch.ConsumerRBACPolicyRolePermission]) {
            self.roleId = roleId
            self.description = description
            self.permissions = permissions
        }
    }
}
