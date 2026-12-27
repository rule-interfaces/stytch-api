public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAuthorizationCheck: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var action: String

        public init(resourceId: String, action: String) {
            self.resourceId = resourceId
            self.action = action
        }
    }
}
