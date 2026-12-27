public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserConnectedAppsResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var connectedApps: [Stytch.UserConnectedApp]
        public var statusCode: Int32

        public init(requestId: String, connectedApps: [Stytch.UserConnectedApp], statusCode: Int32) {
            self.requestId = requestId
            self.connectedApps = connectedApps
            self.statusCode = statusCode
        }
    }
}
