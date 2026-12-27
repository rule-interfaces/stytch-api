public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedApp: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientName: String
        public var clientDescription: String
        public var status: String
        public var fullAccessAllowed: Bool
        public var clientType: String
        public var redirectUrls: [String]
        public var accessTokenExpiryMinutes: Int32
        public var accessTokenTemplateContent: String
        public var postLogoutRedirectUrls: [String]
        public var bypassConsentForOfflineAccess: Bool
        public var creationMethod: String
        public var idTokenTemplateContent: String
        public var clientSecretLastFour: String?
        public var nextClientSecretLastFour: String?
        public var accessTokenCustomAudience: String?
        public var logoUrl: String?
        public var clientIdMetadataUrl: String?

        public init(
            clientId: String,
            clientName: String,
            clientDescription: String,
            status: String,
            fullAccessAllowed: Bool,
            clientType: String,
            redirectUrls: [String],
            accessTokenExpiryMinutes: Int32,
            accessTokenTemplateContent: String,
            postLogoutRedirectUrls: [String],
            bypassConsentForOfflineAccess: Bool,
            creationMethod: String,
            idTokenTemplateContent: String,
            clientSecretLastFour: String? = nil,
            nextClientSecretLastFour: String? = nil,
            accessTokenCustomAudience: String? = nil,
            logoUrl: String? = nil,
            clientIdMetadataUrl: String? = nil
        ) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.status = status
            self.fullAccessAllowed = fullAccessAllowed
            self.clientType = clientType
            self.redirectUrls = redirectUrls
            self.accessTokenExpiryMinutes = accessTokenExpiryMinutes
            self.accessTokenTemplateContent = accessTokenTemplateContent
            self.postLogoutRedirectUrls = postLogoutRedirectUrls
            self.bypassConsentForOfflineAccess = bypassConsentForOfflineAccess
            self.creationMethod = creationMethod
            self.idTokenTemplateContent = idTokenTemplateContent
            self.clientSecretLastFour = clientSecretLastFour
            self.nextClientSecretLastFour = nextClientSecretLastFour
            self.accessTokenCustomAudience = accessTokenCustomAudience
            self.logoUrl = logoUrl
            self.clientIdMetadataUrl = clientIdMetadataUrl
        }
    }
}
