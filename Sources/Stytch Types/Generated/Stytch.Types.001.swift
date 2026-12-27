public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAppsClientsSearchResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var connectedApps: [Stytch.ConnectedApp]
        public var resultsMetadata: Stytch.ConnectedAppsResultsMetadata
        public var statusCode: Int32

        public init(requestId: String, connectedApps: [Stytch.ConnectedApp], resultsMetadata: Stytch.ConnectedAppsResultsMetadata, statusCode: Int32) {
            self.requestId = requestId
            self.connectedApps = connectedApps
            self.resultsMetadata = resultsMetadata
            self.statusCode = statusCode
        }
    }
}
