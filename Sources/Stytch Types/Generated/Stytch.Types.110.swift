public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOSAMLDeleteEncryptionPrivateKeyResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var privateKeyId: String
        public var statusCode: Int32

        public init(requestId: String, privateKeyId: String, statusCode: Int32) {
            self.requestId = requestId
            self.privateKeyId = privateKeyId
            self.statusCode = statusCode
        }
    }
}
