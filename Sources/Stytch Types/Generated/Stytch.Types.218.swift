public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationConnectedAppActiveMember: Hashable, Sendable, JSON.Coded {
        public var memberId: String
        public var grantedScopes: [String]

        public init(memberId: String, grantedScopes: [String]) {
            self.memberId = memberId
            self.grantedScopes = grantedScopes
        }
    }
}
