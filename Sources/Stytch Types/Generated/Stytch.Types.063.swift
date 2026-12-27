public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgPolicy: Hashable, Sendable, JSON.Coded {
        public var roles: [Stytch.B2BRBACPolicyRole]

        public init(roles: [Stytch.B2BRBACPolicyRole]) {
            self.roles = roles
        }
    }
}
