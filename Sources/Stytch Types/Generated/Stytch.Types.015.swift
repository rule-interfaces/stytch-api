public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSCIMConnectionDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var connectionId: String
        public var statusCode: Int32

        public init(requestId: String, connectionId: String, statusCode: Int32) {
            self.requestId = requestId
            self.connectionId = connectionId
            self.statusCode = statusCode
        }
    }
}
