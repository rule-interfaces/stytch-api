public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BTOTPCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var totpRegistrationId: String
        public var secret: String
        public var qrCode: String
        public var recoveryCodes: [String]
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var statusCode: Int32

        @inline(never)
        public init(
            requestId: String,
            memberId: String,
            totpRegistrationId: String,
            secret: String,
            qrCode: String,
            recoveryCodes: [String],
            member: Stytch.Member,
            organization: Stytch.Organization,
            statusCode: Int32
        ) {
            self.requestId = requestId
            self.memberId = memberId
            self.totpRegistrationId = totpRegistrationId
            self.secret = secret
            self.qrCode = qrCode
            self.recoveryCodes = recoveryCodes
            self.member = member
            self.organization = organization
            self.statusCode = statusCode
        }
    }
}
