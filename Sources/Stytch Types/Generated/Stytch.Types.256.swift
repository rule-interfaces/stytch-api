public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CryptoWalletSIWEParamsResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var uri: String
        public var chainId: String
        public var resources: [String]
        public var statusCode: Int32
        public var issuedAt: String?
        public var messageRequestId: String?

        public init(domain: String, uri: String, chainId: String, resources: [String], statusCode: Int32, issuedAt: String? = nil, messageRequestId: String? = nil) {
            self.domain = domain
            self.uri = uri
            self.chainId = chainId
            self.resources = resources
            self.statusCode = statusCode
            self.issuedAt = issuedAt
            self.messageRequestId = messageRequestId
        }
    }
}
