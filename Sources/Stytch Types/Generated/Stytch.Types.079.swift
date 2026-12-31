public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BOAuthAuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var providerSubject: String
        public var providerType: String
        public var sessionToken: String
        public var sessionJwt: String
        public var member: Stytch.Member
        public var organizationId: String
        public var organization: Stytch.Organization
        public var resetSessions: Bool
        public var memberAuthenticated: Bool
        public var intermediateSessionToken: String
        public var statusCode: Int32
        public var memberSession: Stytch.MemberSession?
        public var providerValues: Stytch.B2BOAuthProviderValues?
        public var mfaRequired: Stytch.MfaRequired?
        public var primaryRequired: Stytch.PrimaryRequired?
        public var memberDevice: Stytch.DeviceInfo?
        public var intermediateSessionTokenExpiresAt: String?

        @inline(never)
        public init(
            requestId: String,
            memberId: String,
            providerSubject: String,
            providerType: String,
            sessionToken: String,
            sessionJwt: String,
            member: Stytch.Member,
            organizationId: String,
            organization: Stytch.Organization,
            resetSessions: Bool,
            memberAuthenticated: Bool,
            intermediateSessionToken: String,
            statusCode: Int32,
            memberSession: Stytch.MemberSession? = nil,
            providerValues: Stytch.B2BOAuthProviderValues? = nil,
            mfaRequired: Stytch.MfaRequired? = nil,
            primaryRequired: Stytch.PrimaryRequired? = nil,
            memberDevice: Stytch.DeviceInfo? = nil,
            intermediateSessionTokenExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.providerSubject = providerSubject
            self.providerType = providerType
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.member = member
            self.organizationId = organizationId
            self.organization = organization
            self.resetSessions = resetSessions
            self.memberAuthenticated = memberAuthenticated
            self.intermediateSessionToken = intermediateSessionToken
            self.statusCode = statusCode
            self.memberSession = memberSession
            self.providerValues = providerValues
            self.mfaRequired = mfaRequired
            self.primaryRequired = primaryRequired
            self.memberDevice = memberDevice
            self.intermediateSessionTokenExpiresAt = intermediateSessionTokenExpiresAt
        }
    }
}
