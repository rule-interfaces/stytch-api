public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOSAMLUpdateConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var connection: Stytch.SAMLConnection?

        public init(requestId: String, statusCode: Int32, connection: Stytch.SAMLConnection? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.connection = connection
        }
    }
}
