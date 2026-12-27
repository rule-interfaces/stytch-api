public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IDPOAuthAuthorizeStartResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var user: Stytch.User
        public var client: Stytch.ConnectedAppPublic
        public var consentRequired: Bool
        public var scopeResults: [Stytch.IDPScopeResult]
        public var statusCode: Int32

        public init(requestId: String, userId: String, user: Stytch.User, client: Stytch.ConnectedAppPublic, consentRequired: Bool, scopeResults: [Stytch.IDPScopeResult], statusCode: Int32) {
            self.requestId = requestId
            self.userId = userId
            self.user = user
            self.client = client
            self.consentRequired = consentRequired
            self.scopeResults = scopeResults
            self.statusCode = statusCode
        }
    }
}
