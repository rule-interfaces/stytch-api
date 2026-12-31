public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BMagicAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var methodId: String
        public var resetSessions: Bool
        public var organizationId: String
        public var member: Stytch.Member
        public var sessionToken: String
        public var sessionJwt: String
        public var organization: Stytch.Organization
        public var intermediateSessionToken: String
        public var memberAuthenticated: Bool
        public var statusCode: Int32
        public var memberSession: Stytch.MemberSession?
        public var mfaRequired: Stytch.MfaRequired?
        public var primaryRequired: Stytch.PrimaryRequired?
        public var memberDevice: Stytch.DeviceInfo?
        public var intermediateSessionTokenExpiresAt: String?

        @inline(never)
        public init(
            requestId: String,
            memberId: String,
            methodId: String,
            resetSessions: Bool,
            organizationId: String,
            member: Stytch.Member,
            sessionToken: String,
            sessionJwt: String,
            organization: Stytch.Organization,
            intermediateSessionToken: String,
            memberAuthenticated: Bool,
            statusCode: Int32,
            memberSession: Stytch.MemberSession? = nil,
            mfaRequired: Stytch.MfaRequired? = nil,
            primaryRequired: Stytch.PrimaryRequired? = nil,
            memberDevice: Stytch.DeviceInfo? = nil,
            intermediateSessionTokenExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.methodId = methodId
            self.resetSessions = resetSessions
            self.organizationId = organizationId
            self.member = member
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.organization = organization
            self.intermediateSessionToken = intermediateSessionToken
            self.memberAuthenticated = memberAuthenticated
            self.statusCode = statusCode
            self.memberSession = memberSession
            self.mfaRequired = mfaRequired
            self.primaryRequired = primaryRequired
            self.memberDevice = memberDevice
            self.intermediateSessionTokenExpiresAt = intermediateSessionTokenExpiresAt
        }
    }
}
