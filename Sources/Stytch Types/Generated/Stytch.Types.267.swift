public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct M2MClientWithNextClientSecret: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var nextClientSecret: String
        public var clientName: String
        public var clientDescription: String
        public var status: String
        public var scopes: [String]
        public var clientSecretLastFour: String
        public var trustedMetadata: JSON?
        public var nextClientSecretLastFour: String?

        public init(
            clientId: String,
            nextClientSecret: String,
            clientName: String,
            clientDescription: String,
            status: String,
            scopes: [String],
            clientSecretLastFour: String,
            trustedMetadata: JSON? = nil,
            nextClientSecretLastFour: String? = nil
        ) {
            self.clientId = clientId
            self.nextClientSecret = nextClientSecret
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.status = status
            self.scopes = scopes
            self.clientSecretLastFour = clientSecretLastFour
            self.trustedMetadata = trustedMetadata
            self.nextClientSecretLastFour = nextClientSecretLastFour
        }
    }
}
