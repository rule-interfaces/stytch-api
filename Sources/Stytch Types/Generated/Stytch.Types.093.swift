public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PBKDF2Config: Hashable, Sendable, JSON.Coded {
        public var salt: String
        public var iterationAmount: Int32
        public var keyLength: Int32
        public var algorithm: String

        public init(salt: String, iterationAmount: Int32, keyLength: Int32, algorithm: String) {
            self.salt = salt
            self.iterationAmount = iterationAmount
            self.keyLength = keyLength
            self.algorithm = algorithm
        }
    }
}
