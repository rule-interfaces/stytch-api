public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppPublic: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientName: String
        public var clientDescription: String
        public var clientType: String
        public var logoUrl: String?

        public init(clientId: String, clientName: String, clientDescription: String, clientType: String, logoUrl: String? = nil) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientDescription = clientDescription
            self.clientType = clientType
            self.logoUrl = logoUrl
        }
    }
}
