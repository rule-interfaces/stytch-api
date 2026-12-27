public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var externalId: String?
        public var organizationId: String?
        public var userAction: String?

        public init(externalId: String? = nil, organizationId: String? = nil, userAction: String? = nil) {
            self.externalId = externalId
            self.organizationId = organizationId
            self.userAction = userAction
        }
    }
}
