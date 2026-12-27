public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberCount: Int32
        public var statusCode: Int32

        public init(requestId: String, memberCount: Int32, statusCode: Int32) {
            self.requestId = requestId
            self.memberCount = memberCount
            self.statusCode = statusCode
        }
    }
}
