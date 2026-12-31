public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsMembersUnlinkRetiredEmailResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var organizationId: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var statusCode: Int32

        @inline(never)
        public init(requestId: String, memberId: String, organizationId: String, member: Stytch.Member, organization: Stytch.Organization, statusCode: Int32) {
            self.requestId = requestId
            self.memberId = memberId
            self.organizationId = organizationId
            self.member = member
            self.organization = organization
            self.statusCode = statusCode
        }
    }
}
