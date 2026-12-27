public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLGroupImplicitRoleAssignment: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var group: String

        public init(roleId: String, group: String) {
            self.roleId = roleId
            self.group = group
        }
    }
}
