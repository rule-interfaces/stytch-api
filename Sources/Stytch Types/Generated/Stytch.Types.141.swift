public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var session: Stytch.Session
        public var sessionToken: String
        public var sessionJwt: String
        public var user: Stytch.User
        public var statusCode: Int32
        public var verdict: Stytch.SessionAuthorizationVerdict?

        public init(requestId: String, session: Stytch.Session, sessionToken: String, sessionJwt: String, user: Stytch.User, statusCode: Int32, verdict: Stytch.SessionAuthorizationVerdict? = nil) {
            self.requestId = requestId
            self.session = session
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.user = user
            self.statusCode = statusCode
            self.verdict = verdict
        }
    }
}
