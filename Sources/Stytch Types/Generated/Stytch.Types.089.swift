public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Argon2Config: Hashable, Sendable, JSON.Coded {
        public var salt: String
        public var iterationAmount: Int32
        public var memory: Int32
        public var threads: Int32
        public var keyLength: Int32

        public init(salt: String, iterationAmount: Int32, memory: Int32, threads: Int32, keyLength: Int32) {
            self.salt = salt
            self.iterationAmount = iterationAmount
            self.memory = memory
            self.threads = threads
            self.keyLength = keyLength
        }
    }
}
