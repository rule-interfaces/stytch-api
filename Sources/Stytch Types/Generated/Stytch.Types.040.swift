public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var statusCode: Int32

        public init(requestId: String, memberId: String, statusCode: Int32) {
            self.requestId = requestId
            self.memberId = memberId
            self.statusCode = statusCode
        }
    }
}
