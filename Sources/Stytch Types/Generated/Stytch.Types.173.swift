public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var methodId: String
        public var sessionToken: String
        public var sessionJwt: String
        public var user: Stytch.User
        public var resetSessions: Bool
        public var statusCode: Int32
        public var session: Stytch.Session?
        public var userDevice: Stytch.DeviceInfo?

        @inline(never)
        public init(
            requestId: String,
            userId: String,
            methodId: String,
            sessionToken: String,
            sessionJwt: String,
            user: Stytch.User,
            resetSessions: Bool,
            statusCode: Int32,
            session: Stytch.Session? = nil,
            userDevice: Stytch.DeviceInfo? = nil
        ) {
            self.requestId = requestId
            self.userId = userId
            self.methodId = methodId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.user = user
            self.resetSessions = resetSessions
            self.statusCode = statusCode
            self.session = session
            self.userDevice = userDevice
        }
    }
}
