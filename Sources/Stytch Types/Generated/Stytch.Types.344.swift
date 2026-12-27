public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumerRBACPolicyScopePermission: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var actions: [String]

        public init(resourceId: String, actions: [String]) {
            self.resourceId = resourceId
            self.actions = actions
        }
    }
}
