public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSearchResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var results: [Stytch.User]
        public var resultsMetadata: Stytch.UserResultsMetadata
        public var statusCode: Int32

        public init(requestId: String, results: [Stytch.User], resultsMetadata: Stytch.UserResultsMetadata, statusCode: Int32) {
            self.requestId = requestId
            self.results = results
            self.resultsMetadata = resultsMetadata
            self.statusCode = statusCode
        }
    }
}
