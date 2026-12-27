public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppsClientsSecretsRotateStartResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var connectedApp: Stytch.ConnectedAppWithNextClientSecret
        public var statusCode: Int32

        public init(requestId: String, connectedApp: Stytch.ConnectedAppWithNextClientSecret, statusCode: Int32) {
            self.requestId = requestId
            self.connectedApp = connectedApp
            self.statusCode = statusCode
        }
    }
}
