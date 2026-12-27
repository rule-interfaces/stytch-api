public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersSearchResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var members: [Stytch.Member]
        public var resultsMetadata: Stytch.OrganizationResultsMetadata
        public var organizations: [String: Stytch.Organization]
        public var statusCode: Int32

        public init(requestId: String, members: [Stytch.Member], resultsMetadata: Stytch.OrganizationResultsMetadata, organizations: [String: Stytch.Organization], statusCode: Int32) {
            self.requestId = requestId
            self.members = members
            self.resultsMetadata = resultsMetadata
            self.organizations = organizations
            self.statusCode = statusCode
        }
    }
}
