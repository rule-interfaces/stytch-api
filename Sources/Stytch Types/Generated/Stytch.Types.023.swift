public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDeleteExternalIdResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var organization: Stytch.Organization
        public var statusCode: Int32

        public init(requestId: String, organization: Stytch.Organization, statusCode: Int32) {
            self.requestId = requestId
            self.organization = organization
            self.statusCode = statusCode
        }
    }
}
