public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var statusCode: Int32
        public var webauthnRegistration: Stytch.WebAuthnRegistration?

        public init(requestId: String, statusCode: Int32, webauthnRegistration: Stytch.WebAuthnRegistration? = nil) {
            self.requestId = requestId
            self.statusCode = statusCode
            self.webauthnRegistration = webauthnRegistration
        }
    }
}
