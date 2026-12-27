public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HubspotProviderInfo: Hashable, Sendable, JSON.Coded {
        public var providerSubject: String
        public var providerTenantId: String
        public var accessToken: String
        public var accessTokenExpiresIn: Int32
        public var scopes: [String]
        public var refreshToken: String?

        public init(providerSubject: String, providerTenantId: String, accessToken: String, accessTokenExpiresIn: Int32, scopes: [String], refreshToken: String? = nil) {
            self.providerSubject = providerSubject
            self.providerTenantId = providerTenantId
            self.accessToken = accessToken
            self.accessTokenExpiresIn = accessTokenExpiresIn
            self.scopes = scopes
            self.refreshToken = refreshToken
        }
    }
}
