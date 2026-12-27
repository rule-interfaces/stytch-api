public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BOAuthProviderValues: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]
        public var accessToken: String?
        public var refreshToken: String?
        public var expiresAt: String?
        public var idToken: String?

        public init(scopes: [String], accessToken: String? = nil, refreshToken: String? = nil, expiresAt: String? = nil, idToken: String? = nil) {
            self.scopes = scopes
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.expiresAt = expiresAt
            self.idToken = idToken
        }
    }
}
