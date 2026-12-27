public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersOAuthProvidersSlackResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var providerType: String
        public var registrations: [Stytch.SlackProviderInfo]
        public var statusCode: Int32

        public init(requestId: String, providerType: String, registrations: [Stytch.SlackProviderInfo], statusCode: Int32) {
            self.requestId = requestId
            self.providerType = providerType
            self.registrations = registrations
            self.statusCode = statusCode
        }
    }
}
