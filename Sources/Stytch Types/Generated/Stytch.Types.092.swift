public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScryptConfig: Hashable, Sendable, JSON.Coded {
        public var salt: String
        public var nParameter: Int32
        public var rParameter: Int32
        public var pParameter: Int32
        public var keyLength: Int32

        public init(salt: String, nParameter: Int32, rParameter: Int32, pParameter: Int32, keyLength: Int32) {
            self.salt = salt
            self.nParameter = nParameter
            self.rParameter = rParameter
            self.pParameter = pParameter
            self.keyLength = keyLength
        }
    }
}
