public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct B2BSessionGetJWKSResponse: Hashable, Sendable, JSON.Coded {
        public var keys: [Stytch.JWK]
        public var requestId: String
        public var statusCode: Int32

        public init(keys: [Stytch.JWK], requestId: String, statusCode: Int32) {
            self.keys = keys
            self.requestId = requestId
            self.statusCode = statusCode
        }
    }
}
