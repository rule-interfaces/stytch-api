public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailImplicitRoleAssignment: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var roleId: String

        public init(domain: String, roleId: String) {
            self.domain = domain
            self.roleId = roleId
        }
    }
}
