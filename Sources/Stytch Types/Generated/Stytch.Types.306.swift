public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnFactor: Hashable, Sendable, JSON.Coded {
        public var webauthnRegistrationId: String
        public var domain: String
        public var userAgent: String?

        public init(webauthnRegistrationId: String, domain: String, userAgent: String? = nil) {
            self.webauthnRegistrationId = webauthnRegistrationId
            self.domain = domain
            self.userAgent = userAgent
        }
    }
}
