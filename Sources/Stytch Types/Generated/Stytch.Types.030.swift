public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersOIDCProvidersResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var registrations: [Stytch.OIDCProviderInfo]
        public var statusCode: Int32

        public init(requestId: String, registrations: [Stytch.OIDCProviderInfo], statusCode: Int32) {
            self.requestId = requestId
            self.registrations = registrations
            self.statusCode = statusCode
        }
    }
}
