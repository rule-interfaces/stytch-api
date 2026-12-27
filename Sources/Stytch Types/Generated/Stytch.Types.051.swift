public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSessionAuthorizationCheck: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var resourceId: String
        public var action: String

        public init(organizationId: String, resourceId: String, action: String) {
            self.organizationId = organizationId
            self.resourceId = resourceId
            self.action = action
        }
    }
}
