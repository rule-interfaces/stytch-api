public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberSession: Hashable, Sendable, JSON.Coded {
        public var memberSessionId: String
        public var memberId: String
        public var startedAt: String
        public var lastAccessedAt: String
        public var expiresAt: String
        public var authenticationFactors: [Stytch.AuthenticationFactor]
        public var organizationId: String
        public var roles: [String]
        public var organizationSlug: String
        public var customClaims: JSON?

        public init(
            memberSessionId: String,
            memberId: String,
            startedAt: String,
            lastAccessedAt: String,
            expiresAt: String,
            authenticationFactors: [Stytch.AuthenticationFactor],
            organizationId: String,
            roles: [String],
            organizationSlug: String,
            customClaims: JSON? = nil
        ) {
            self.memberSessionId = memberSessionId
            self.memberId = memberId
            self.startedAt = startedAt
            self.lastAccessedAt = lastAccessedAt
            self.expiresAt = expiresAt
            self.authenticationFactors = authenticationFactors
            self.organizationId = organizationId
            self.roles = roles
            self.organizationSlug = organizationSlug
            self.customClaims = customClaims
        }
    }
}
