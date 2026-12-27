public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppsClientsSecretsRotateCancelResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var connectedApp: Stytch.ConnectedApp
        public var statusCode: Int32

        public init(requestId: String, connectedApp: Stytch.ConnectedApp, statusCode: Int32) {
            self.requestId = requestId
            self.connectedApp = connectedApp
            self.statusCode = statusCode
        }
    }
}
