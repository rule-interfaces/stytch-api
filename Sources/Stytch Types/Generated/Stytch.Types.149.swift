public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIWEParams: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var uri: String
        public var resources: [String]
        public var chainId: String?
        public var statement: String?
        public var issuedAt: String?
        public var notBefore: String?
        public var messageRequestId: String?

        public init(
            domain: String,
            uri: String,
            resources: [String],
            chainId: String? = nil,
            statement: String? = nil,
            issuedAt: String? = nil,
            notBefore: String? = nil,
            messageRequestId: String? = nil
        ) {
            self.domain = domain
            self.uri = uri
            self.resources = resources
            self.chainId = chainId
            self.statement = statement
            self.issuedAt = issuedAt
            self.notBefore = notBefore
            self.messageRequestId = messageRequestId
        }
    }
}
