public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRole: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var description: String
        public var permissions: [Stytch.CustomRolePermission]

        public init(roleId: String, description: String, permissions: [Stytch.CustomRolePermission]) {
            self.roleId = roleId
            self.description = description
            self.permissions = permissions
        }
    }
}
