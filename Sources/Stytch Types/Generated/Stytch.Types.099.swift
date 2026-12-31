public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BPasswordsSessionResetResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var sessionToken: String
        public var sessionJwt: String
        public var intermediateSessionToken: String
        public var memberAuthenticated: Bool
        public var statusCode: Int32
        public var memberSession: Stytch.MemberSession?
        public var mfaRequired: Stytch.MfaRequired?
        public var memberDevice: Stytch.DeviceInfo?
        public var intermediateSessionTokenExpiresAt: String?

        @inline(never)
        public init(
            requestId: String,
            memberId: String,
            member: Stytch.Member,
            organization: Stytch.Organization,
            sessionToken: String,
            sessionJwt: String,
            intermediateSessionToken: String,
            memberAuthenticated: Bool,
            statusCode: Int32,
            memberSession: Stytch.MemberSession? = nil,
            mfaRequired: Stytch.MfaRequired? = nil,
            memberDevice: Stytch.DeviceInfo? = nil,
            intermediateSessionTokenExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.member = member
            self.organization = organization
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.intermediateSessionToken = intermediateSessionToken
            self.memberAuthenticated = memberAuthenticated
            self.statusCode = statusCode
            self.memberSession = memberSession
            self.mfaRequired = mfaRequired
            self.memberDevice = memberDevice
            self.intermediateSessionTokenExpiresAt = intermediateSessionTokenExpiresAt
        }
    }
}
