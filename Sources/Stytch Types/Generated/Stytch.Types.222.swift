public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackProviderInfo: Hashable, Sendable, JSON.Coded {
        public var providerSubject: String
        public var providerTenantId: String
        public var accessToken: String
        public var scopes: [String]
        public var botAccessToken: String
        public var botScopes: [String]

        public init(providerSubject: String, providerTenantId: String, accessToken: String, scopes: [String], botAccessToken: String, botScopes: [String]) {
            self.providerSubject = providerSubject
            self.providerTenantId = providerTenantId
            self.accessToken = accessToken
            self.scopes = scopes
            self.botAccessToken = botAccessToken
            self.botScopes = botScopes
        }
    }
}
