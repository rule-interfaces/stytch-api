public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAuthorizationVerdict: Hashable, Sendable, JSON.Coded {
        public var authorized: Bool
        public var grantingRoles: [String]

        public init(authorized: Bool, grantingRoles: [String]) {
            self.authorized = authorized
            self.grantingRoles = grantingRoles
        }
    }
}
