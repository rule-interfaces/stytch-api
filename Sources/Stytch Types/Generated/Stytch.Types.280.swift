public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRole: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var sources: [Stytch.MemberRoleSource]

        public init(roleId: String, sources: [Stytch.MemberRoleSource]) {
            self.roleId = roleId
            self.sources = sources
        }
    }
}
