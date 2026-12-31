public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BIDPOAuthAuthorizeStartResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var client: Stytch.ConnectedAppPublic
        public var consentRequired: Bool
        public var scopeResults: [Stytch.B2BIDPScopeResult]
        public var statusCode: Int32

        @inline(never)
        public init(
            requestId: String,
            memberId: String,
            member: Stytch.Member,
            organization: Stytch.Organization,
            client: Stytch.ConnectedAppPublic,
            consentRequired: Bool,
            scopeResults: [Stytch.B2BIDPScopeResult],
            statusCode: Int32
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.member = member
            self.organization = organization
            self.client = client
            self.consentRequired = consentRequired
            self.scopeResults = scopeResults
            self.statusCode = statusCode
        }
    }
}
