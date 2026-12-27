public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public var sessionId: String
        public var userId: String
        public var authenticationFactors: [Stytch.AuthenticationFactor]
        public var roles: [String]
        public var startedAt: String?
        public var lastAccessedAt: String?
        public var expiresAt: String?
        public var attributes: Stytch.Attributes?
        public var customClaims: JSON?

        public init(
            sessionId: String,
            userId: String,
            authenticationFactors: [Stytch.AuthenticationFactor],
            roles: [String],
            startedAt: String? = nil,
            lastAccessedAt: String? = nil,
            expiresAt: String? = nil,
            attributes: Stytch.Attributes? = nil,
            customClaims: JSON? = nil
        ) {
            self.sessionId = sessionId
            self.userId = userId
            self.authenticationFactors = authenticationFactors
            self.roles = roles
            self.startedAt = startedAt
            self.lastAccessedAt = lastAccessedAt
            self.expiresAt = expiresAt
            self.attributes = attributes
            self.customClaims = customClaims
        }
    }
}
