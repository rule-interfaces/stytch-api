public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsumerRBACPolicyResource: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var description: String
        public var actions: [String]

        public init(resourceId: String, description: String, actions: [String]) {
            self.resourceId = resourceId
            self.description = description
            self.actions = actions
        }
    }
}
