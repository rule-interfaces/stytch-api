public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthProviderValues: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var refreshToken: String
        public var idToken: String
        public var scopes: [String]
        public var expiresAt: String?

        public init(accessToken: String, refreshToken: String, idToken: String, scopes: [String], expiresAt: String? = nil) {
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.idToken = idToken
            self.scopes = scopes
            self.expiresAt = expiresAt
        }
    }
}
