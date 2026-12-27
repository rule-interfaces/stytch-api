public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BMagicLinksDiscoveryAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var intermediateSessionToken: String
        public var emailAddress: String
        public var discoveredOrganizations: [Stytch.DiscoveredOrganization]
        public var statusCode: Int32
        public var intermediateSessionTokenExpiresAt: String?

        public init(
            requestId: String,
            intermediateSessionToken: String,
            emailAddress: String,
            discoveredOrganizations: [Stytch.DiscoveredOrganization],
            statusCode: Int32,
            intermediateSessionTokenExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.intermediateSessionToken = intermediateSessionToken
            self.emailAddress = emailAddress
            self.discoveredOrganizations = discoveredOrganizations
            self.statusCode = statusCode
            self.intermediateSessionTokenExpiresAt = intermediateSessionTokenExpiresAt
        }
    }
}
