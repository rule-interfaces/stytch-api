public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppWithNextClientSecret: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientName: String
        public var clientDescription: String
        public var status: String
        public var clientSecretLastFour: String
        public var fullAccessAllowed: Bool
        public var clientType: String
        public var redirectUrls: [String]
        public var nextClientSecret: String
        public var accessTokenExpiryMinutes: Int32
        public var accessTokenTemplateContent: String
        public var postLogoutRedirectUrls: [String]
        public var bypassConsentForOfflineAccess: Bool
        public var idTokenTemplateContent: String
        public var nextClientSecretLastFour: String?
        public var accessTokenCustomAudience: String?
        public var logoUrl: String?
        public var clientIdMetadataUrl: String?

        public init(
            clientId: String,
            clientName: String,
            clientDescription: String,
            status: String,
            clientSecretLastFour: String,
            fullAccessAllowed: Bool,
            clientType: String,
            redirectUrls: [String],
            nextClientSecret: String,
            accessTokenExpiryMinutes: Int32,
            accessTokenTemplateContent: String,
            postLogoutRedirectUrls: [String],
            bypassConsentForOfflineAccess: Bool,
            idTokenTemplateContent: String,
            nextClientSecretLastFour: String? = nil,
            accessTokenCustomAudience: String? = nil,
            logoUrl: String? = nil,
            clientIdMetadataUrl: String? = nil
        ) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.status = status
            self.clientSecretLastFour = clientSecretLastFour
            self.fullAccessAllowed = fullAccessAllowed
            self.clientType = clientType
            self.redirectUrls = redirectUrls
            self.nextClientSecret = nextClientSecret
            self.accessTokenExpiryMinutes = accessTokenExpiryMinutes
            self.accessTokenTemplateContent = accessTokenTemplateContent
            self.postLogoutRedirectUrls = postLogoutRedirectUrls
            self.bypassConsentForOfflineAccess = bypassConsentForOfflineAccess
            self.idTokenTemplateContent = idTokenTemplateContent
            self.nextClientSecretLastFour = nextClientSecretLastFour
            self.accessTokenCustomAudience = accessTokenCustomAudience
            self.logoUrl = logoUrl
            self.clientIdMetadataUrl = clientIdMetadataUrl
        }
    }
}
