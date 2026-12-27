public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOOIDCUpdateConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var connection: Stytch.OIDCConnection?
        public var warning: String?

        public init(requestId: String, statusCode: Int32, connection: Stytch.OIDCConnection? = nil, warning: String? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.connection = connection
            self.warning = warning
        }
    }
}
