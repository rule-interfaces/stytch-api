public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BPasswordsEmailRequireResetResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var memberId: String?
        public var member: Stytch.Member?
        public var organization: Stytch.Organization?

        @inline(never)
        public init(requestId: String, statusCode: Int32, memberId: String? = nil, member: Stytch.Member? = nil, organization: Stytch.Organization? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.memberId = memberId
            self.member = member
            self.organization = organization
        }
    }
}
