public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var token: String
        public var statusCode: Int32

        public init(requestId: String, userId: String, token: String, statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.token = token
            self.statusCode = statusCode
        }
    }
}
