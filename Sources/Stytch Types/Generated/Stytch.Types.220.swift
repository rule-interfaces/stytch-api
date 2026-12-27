public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCProviderInfo: Hashable, Sendable, JSON.Coded {
        public var providerSubject: String
        public var idToken: String
        public var accessToken: String
        public var accessTokenExpiresIn: Int32
        public var scopes: [String]
        public var connectionId: String
        public var refreshToken: String?

        public init(providerSubject: String, idToken: String, accessToken: String, accessTokenExpiresIn: Int32, scopes: [String], connectionId: String, refreshToken: String? = nil) {
            self.providerSubject = providerSubject
            self.idToken = idToken
            self.accessToken = accessToken
            self.accessTokenExpiresIn = accessTokenExpiresIn
            self.scopes = scopes
            self.connectionId = connectionId
            self.refreshToken = refreshToken
        }
    }
}
