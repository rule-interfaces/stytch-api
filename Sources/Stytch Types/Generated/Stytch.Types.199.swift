public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TOTPRecoverResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var totpId: String
        public var userId: String
        public var sessionToken: String
        public var sessionJwt: String
        public var user: Stytch.User
        public var statusCode: Int32
        public var session: Stytch.Session?
        public var userDevice: Stytch.DeviceInfo?

        @inline(never)
        public init(
            requestId: String,
            totpId: String,
            userId: String,
            sessionToken: String,
            sessionJwt: String,
            user: Stytch.User,
            statusCode: Int32,
            session: Stytch.Session? = nil,
            userDevice: Stytch.DeviceInfo? = nil
        ) {
            self.requestId = requestId
            self.totpId = totpId
            self.userId = userId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.user = user
            self.statusCode = statusCode
            self.session = session
            self.userDevice = userDevice
        }
    }
}
