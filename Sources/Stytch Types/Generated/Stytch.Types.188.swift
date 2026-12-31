public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var providerSubject: String
        public var providerType: String
        public var sessionToken: String
        public var sessionJwt: String
        public var providerValues: Stytch.OAuthProviderValues
        public var user: Stytch.User
        public var resetSessions: Bool
        public var oauthUserRegistrationId: String
        public var statusCode: Int32
        public var userSession: Stytch.Session?
        public var userDevice: Stytch.DeviceInfo?

        @inline(never)
        public init(
            requestId: String,
            userId: String,
            providerSubject: String,
            providerType: String,
            sessionToken: String,
            sessionJwt: String,
            providerValues: Stytch.OAuthProviderValues,
            user: Stytch.User,
            resetSessions: Bool,
            oauthUserRegistrationId: String,
            statusCode: Int32,
            userSession: Stytch.Session? = nil,
            userDevice: Stytch.DeviceInfo? = nil
        ) {
            self.requestId = requestId
            self.userId = userId
            self.providerSubject = providerSubject
            self.providerType = providerType
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.providerValues = providerValues
            self.user = user
            self.resetSessions = resetSessions
            self.oauthUserRegistrationId = oauthUserRegistrationId
            self.statusCode = statusCode
            self.userSession = userSession
            self.userDevice = userDevice
        }
    }
}
