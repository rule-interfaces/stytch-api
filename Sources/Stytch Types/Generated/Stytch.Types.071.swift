public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryIntermediateSessionsExchangeResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var sessionToken: String
        public var sessionJwt: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var memberAuthenticated: Bool
        public var intermediateSessionToken: String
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
            sessionToken: String,
            sessionJwt: String,
            member: Stytch.Member,
            organization: Stytch.Organization,
            memberAuthenticated: Bool,
            intermediateSessionToken: String,
            statusCode: Int32,
            memberSession: Stytch.MemberSession? = nil,
            mfaRequired: Stytch.MfaRequired? = nil,
            primaryRequired: Stytch.PrimaryRequired? = nil,
            memberDevice: Stytch.DeviceInfo? = nil,
            intermediateSessionTokenExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.member = member
            self.organization = organization
            self.memberAuthenticated = memberAuthenticated
            self.intermediateSessionToken = intermediateSessionToken
            self.statusCode = statusCode
            self.memberSession = memberSession
            self.mfaRequired = mfaRequired
            self.primaryRequired = primaryRequired
            self.memberDevice = memberDevice
            self.intermediateSessionTokenExpiresAt = intermediateSessionTokenExpiresAt
        }
    }
}
