public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptionPrivateKey: Hashable, Sendable, JSON.Coded {
        public var privateKeyId: String
        public var privateKey: String
        public var createdAt: String?

        public init(privateKeyId: String, privateKey: String, createdAt: String? = nil) {
            self.privateKeyId = privateKeyId
            self.privateKey = privateKey
            self.createdAt = createdAt
        }
    }
}
