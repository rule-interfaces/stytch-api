public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Membership: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var details: JSON?
        public var member: Stytch.Member?

        @inline(never)
        public init(type: String, details: JSON? = nil, member: Stytch.Member? = nil) {
            self.type = type
            self.details = details
            self.member = member
        }
    }
}
