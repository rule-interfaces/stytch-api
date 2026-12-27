public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Password: Hashable, Sendable, JSON.Coded {
        public var passwordId: String
        public var requiresReset: Bool

        public init(passwordId: String, requiresReset: Bool) {
            self.passwordId = passwordId
            self.requiresReset = requiresReset
        }
    }
}
