public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BRBACPolicyRole: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var description: String
        public var permissions: [Stytch.B2BRBACPolicyRolePermission]

        public init(roleId: String, description: String, permissions: [Stytch.B2BRBACPolicyRolePermission]) {
            self.roleId = roleId
            self.description = description
            self.permissions = permissions
        }
    }
}
