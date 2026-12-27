public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubProviderInfo: Hashable, Sendable, JSON.Coded {
        public var providerSubject: String
        public var providerTenantIds: [String]
        public var accessToken: String
        public var scopes: [String]

        public init(providerSubject: String, providerTenantIds: [String], accessToken: String, scopes: [String]) {
            self.providerSubject = providerSubject
            self.providerTenantIds = providerTenantIds
            self.accessToken = accessToken
            self.scopes = scopes
        }
    }
}
