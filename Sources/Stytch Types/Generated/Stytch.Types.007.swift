public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppsClientsDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var clientId: String
        public var statusCode: Int32

        public init(requestId: String, clientId: String, statusCode: Int32) {
            self.requestId = requestId
            self.clientId = clientId
            self.statusCode = statusCode
        }
    }
}
