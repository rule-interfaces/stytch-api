public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryListResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var emailAddress: String
        public var discoveredOrganizations: [Stytch.DiscoveredOrganization]
        public var statusCode: Int32
        public var organizationIdHint: String?

        public init(requestId: String, emailAddress: String, discoveredOrganizations: [Stytch.DiscoveredOrganization], statusCode: Int32, organizationIdHint: String? = nil) {
            self.requestId = requestId
            self.emailAddress = emailAddress
            self.discoveredOrganizations = discoveredOrganizations
            self.statusCode = statusCode
            self.organizationIdHint = organizationIdHint
        }
    }
}
