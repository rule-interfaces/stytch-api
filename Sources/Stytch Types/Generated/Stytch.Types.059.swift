public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSessionGetResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var memberSessions: [Stytch.MemberSession]
        public var statusCode: Int32

        public init(requestId: String, memberSessions: [Stytch.MemberSession], statusCode: Int32) {
            self.requestId = requestId
            self.memberSessions = memberSessions
            self.statusCode = statusCode
        }
    }
}
