public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMGroupImplicitRoleAssignments: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var groupId: String
        public var groupName: String

        public init(roleId: String, groupId: String, groupName: String) {
            self.roleId = roleId
            self.groupId = groupId
            self.groupName = groupName
        }
    }
}
