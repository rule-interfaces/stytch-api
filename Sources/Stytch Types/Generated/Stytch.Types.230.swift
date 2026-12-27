public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryRequired: Hashable, Sendable, JSON.Coded {
        public var allowedAuthMethods: [String]

        public init(allowedAuthMethods: [String]) {
            self.allowedAuthMethods = allowedAuthMethods
        }
    }
}
