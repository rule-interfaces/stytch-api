public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSCIMConnectionCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var connection: Stytch.SCIMConnectionWithToken?

        public init(requestId: String, statusCode: Int32, connection: Stytch.SCIMConnectionWithToken? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.connection = connection
        }
    }
}
