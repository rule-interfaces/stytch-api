public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BOAuthDiscoveryAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var intermediateSessionToken: String
        public var emailAddress: String
        public var discoveredOrganizations: [Stytch.DiscoveredOrganization]
        public var providerType: String
        public var providerTenantId: String
        public var providerTenantIds: [String]
        public var fullName: String
        public var statusCode: Int32
        public var intermediateSessionTokenExpiresAt: String?

        public init(
            requestId: String,
            intermediateSessionToken: String,
            emailAddress: String,
            discoveredOrganizations: [Stytch.DiscoveredOrganization],
            providerType: String,
            providerTenantId: String,
            providerTenantIds: [String],
            fullName: String,
            statusCode: Int32,
            intermediateSessionTokenExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.intermediateSessionToken = intermediateSessionToken
            self.emailAddress = emailAddress
            self.discoveredOrganizations = discoveredOrganizations
            self.providerType = providerType
            self.providerTenantId = providerTenantId
            self.providerTenantIds = providerTenantIds
            self.fullName = fullName
            self.statusCode = statusCode
            self.intermediateSessionTokenExpiresAt = intermediateSessionTokenExpiresAt
        }
    }
}
