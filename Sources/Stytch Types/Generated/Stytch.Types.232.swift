import Coder_Macros
public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JWK: Hashable, Sendable, JSON.Coded {
        public var kty: String
        public var use: String
        public var keyOps: [String]
        public var alg: String
        public var kid: String
        public var x5c: [String]
        @Named("x5tS256")
        public var x5tS256: String
        public var n: String
        public var e: String

        public init(kty: String, use: String, keyOps: [String], alg: String, kid: String, x5c: [String], x5tS256: String, n: String, e: String) {
            self.kty = kty
            self.use = use
            self.keyOps = keyOps
            self.alg = alg
            self.kid = kid
            self.x5c = x5c
            self.x5tS256 = x5tS256
            self.n = n
            self.e = e
        }
    }
}
