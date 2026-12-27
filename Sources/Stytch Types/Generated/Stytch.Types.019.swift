public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSearchResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var organizations: [Stytch.Organization]
        public var resultsMetadata: Stytch.OrganizationResultsMetadata
        public var statusCode: Int32

        public init(requestId: String, organizations: [Stytch.Organization], resultsMetadata: Stytch.OrganizationResultsMetadata, statusCode: Int32) {
            self.requestId = requestId
            self.organizations = organizations
            self.resultsMetadata = resultsMetadata
            self.statusCode = statusCode
        }
    }
}
