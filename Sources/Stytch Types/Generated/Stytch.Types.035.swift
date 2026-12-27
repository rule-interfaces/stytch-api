public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersOAuthProvidersMicrosoftResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var providerType: String
        public var providerSubject: String
        public var accessToken: String
        public var accessTokenExpiresIn: Int32
        public var idToken: String
        public var scopes: [String]
        public var statusCode: Int32
        public var refreshToken: String?

        public init(
            requestId: String,
            providerType: String,
            providerSubject: String,
            accessToken: String,
            accessTokenExpiresIn: Int32,
            idToken: String,
            scopes: [String],
            statusCode: Int32,
            refreshToken: String? = nil
        ) {
            self.requestId = requestId
            self.providerType = providerType
            self.providerSubject = providerSubject
            self.accessToken = accessToken
            self.accessTokenExpiresIn = accessTokenExpiresIn
            self.idToken = idToken
            self.scopes = scopes
            self.statusCode = statusCode
            self.refreshToken = refreshToken
        }
    }
}
