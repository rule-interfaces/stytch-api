public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSCIMConnectionRotateCompleteResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var connection: Stytch.SCIMConnection?

        public init(requestId: String, statusCode: Int32, connection: Stytch.SCIMConnection? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.connection = connection
        }
    }
}
