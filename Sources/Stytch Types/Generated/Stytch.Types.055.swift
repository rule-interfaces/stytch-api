public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSessionExchangeAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var sessionToken: String
        public var sessionJwt: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var statusCode: Int32
        public var memberSession: Stytch.MemberSession?
        public var memberDevice: Stytch.DeviceInfo?

        @inline(never)
        public init(
            requestId: String,
            memberId: String,
            sessionToken: String,
            sessionJwt: String,
            member: Stytch.Member,
            organization: Stytch.Organization,
            statusCode: Int32,
            memberSession: Stytch.MemberSession? = nil,
            memberDevice: Stytch.DeviceInfo? = nil
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
            self.member = member
            self.organization = organization
            self.statusCode = statusCode
            self.memberSession = memberSession
            self.memberDevice = memberDevice
        }
    }
}
