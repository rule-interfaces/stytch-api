public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct M2MClientsCreateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var m2mClient: Stytch.M2MClientWithClientSecret
        public var statusCode: Int32

        public init(requestId: String, m2mClient: Stytch.M2MClientWithClientSecret, statusCode: Int32) {
            self.requestId = requestId
            self.m2mClient = m2mClient
            self.statusCode = statusCode
        }
    }
}
