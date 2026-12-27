public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BIDPOAuthAuthorizeResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var redirectUri: String
        public var statusCode: Int32
        public var authorizationCode: String?

        public init(requestId: String, redirectUri: String, statusCode: Int32, authorizationCode: String? = nil) {
            self.requestId = requestId
            self.redirectUri = redirectUri
            self.statusCode = statusCode
            self.authorizationCode = authorizationCode
        }
    }
}
