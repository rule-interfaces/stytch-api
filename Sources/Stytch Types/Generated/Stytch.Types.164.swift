public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct M2MClientsSearchResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var m2mClients: [Stytch.M2MClient]
        public var resultsMetadata: Stytch.M2MResultsMetadata
        public var statusCode: Int32

        public init(requestId: String, m2mClients: [Stytch.M2MClient], resultsMetadata: Stytch.M2MResultsMetadata, statusCode: Int32) {
            self.requestId = requestId
            self.m2mClients = m2mClients
            self.resultsMetadata = resultsMetadata
            self.statusCode = statusCode
        }
    }
}
