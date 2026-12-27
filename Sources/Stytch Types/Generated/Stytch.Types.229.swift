public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MfaRequired: Hashable, Sendable, JSON.Coded {
        public var memberOptions: Stytch.MemberOptions?
        public var secondaryAuthInitiated: String?

        public init(memberOptions: Stytch.MemberOptions? = nil, secondaryAuthInitiated: String? = nil) {
            self.memberOptions = memberOptions
            self.secondaryAuthInitiated = secondaryAuthInitiated
        }
    }
}
