public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var organizationId: String
        public var statusCode: Int32

        public init(requestId: String, organizationId: String, statusCode: Int32) {
            self.requestId = requestId
            self.organizationId = organizationId
            self.statusCode = statusCode
        }
    }
}
