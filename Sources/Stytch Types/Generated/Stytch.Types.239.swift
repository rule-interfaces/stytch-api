public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCConnection: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var connectionId: String
        public var status: String
        public var displayName: String
        public var redirectUrl: String
        public var clientId: String
        public var clientSecret: String
        public var issuer: String
        public var authorizationUrl: String
        public var tokenUrl: String
        public var userinfoUrl: String
        public var jwksUrl: String
        public var identityProvider: String
        public var customScopes: String
        public var attributeMapping: JSON?

        public init(
            organizationId: String,
            connectionId: String,
            status: String,
            displayName: String,
            redirectUrl: String,
            clientId: String,
            clientSecret: String,
            issuer: String,
            authorizationUrl: String,
            tokenUrl: String,
            userinfoUrl: String,
            jwksUrl: String,
            identityProvider: String,
            customScopes: String,
            attributeMapping: JSON? = nil
        ) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.status = status
            self.displayName = displayName
            self.redirectUrl = redirectUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.issuer = issuer
            self.authorizationUrl = authorizationUrl
            self.tokenUrl = tokenUrl
            self.userinfoUrl = userinfoUrl
            self.jwksUrl = jwksUrl
            self.identityProvider = identityProvider
            self.customScopes = customScopes
            self.attributeMapping = attributeMapping
        }
    }
}
