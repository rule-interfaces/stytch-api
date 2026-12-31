public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BTOTPMigrateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var member: Stytch.Member
        public var organization: Stytch.Organization
        public var totpRegistrationId: String
        public var recoveryCodes: [String]
        public var statusCode: Int32

        @inline(never)
        public init(requestId: String, memberId: String, member: Stytch.Member, organization: Stytch.Organization, totpRegistrationId: String, recoveryCodes: [String], statusCode: Int32) {
            self.requestId = requestId
            self.memberId = memberId
            self.member = member
            self.organization = organization
            self.totpRegistrationId = totpRegistrationId
            self.recoveryCodes = recoveryCodes
            self.statusCode = statusCode
        }
    }
}
