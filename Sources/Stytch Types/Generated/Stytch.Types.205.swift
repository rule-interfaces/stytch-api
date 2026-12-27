public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnListCredentialsResponse: Hashable, Sendable, JSON.Coded {
        public var credentials: [Stytch.WebAuthnCredential]
        public var requestId: String
        public var statusCode: Int32

        public init(credentials: [Stytch.WebAuthnCredential], requestId: String, statusCode: Int32) {
            self.credentials = credentials
            self.requestId = requestId
            self.statusCode = statusCode
        }
    }
}
