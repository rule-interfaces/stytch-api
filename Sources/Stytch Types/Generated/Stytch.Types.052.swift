public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSessionAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberSession: Stytch.MemberSession
        public var sessionToken: String
        public var sessionJwt: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var statusCode: Int32
        public var verdict: Stytch.B2BSessionAuthorizationVerdict?

        @inline(never)
        public init(
            requestId: String,
            memberSession: Stytch.MemberSession,
            sessionToken: String,
            sessionJwt: String,
            member: Stytch.Member,
            organization: Stytch.Organization,
            statusCode: Int32,
            verdict: Stytch.B2BSessionAuthorizationVerdict? = nil
        ) {
            self.requestId = requestId
            self.memberSession = memberSession
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.member = member
            self.organization = organization
            self.statusCode = statusCode
            self.verdict = verdict
        }
    }
}
