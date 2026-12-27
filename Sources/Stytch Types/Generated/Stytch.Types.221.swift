public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberConnectedApp: Hashable, Sendable, JSON.Coded {
        public var connectedAppId: String
        public var name: String
        public var description: String
        public var clientType: String
        public var scopesGranted: String
        public var logoUrl: String?

        public init(connectedAppId: String, name: String, description: String, clientType: String, scopesGranted: String, logoUrl: String? = nil) {
            self.connectedAppId = connectedAppId
            self.name = name
            self.description = description
            self.clientType = clientType
            self.scopesGranted = scopesGranted
            self.logoUrl = logoUrl
        }
    }
}
