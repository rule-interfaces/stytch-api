public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BPasswordsEmailResetStartResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberId: String
        public var memberEmailId: String
        public var member: Stytch.Member
        public var statusCode: Int32

        @inline(never)
        public init(requestId: String, memberId: String, memberEmailId: String, member: Stytch.Member, statusCode: Int32) {
            self.requestId = requestId
            self.memberId = memberId
            self.memberEmailId = memberEmailId
            self.member = member
            self.statusCode = statusCode
        }
    }
}
