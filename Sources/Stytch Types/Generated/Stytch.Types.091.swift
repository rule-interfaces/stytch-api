public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SHA512Config: Hashable, Sendable, JSON.Coded {
        public var prependSalt: String
        public var appendSalt: String

        public init(prependSalt: String, appendSalt: String) {
            self.prependSalt = prependSalt
            self.appendSalt = appendSalt
        }
    }
}
