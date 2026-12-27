public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnRegistration: Hashable, Sendable, JSON.Coded {
        public var webauthnRegistrationId: String
        public var domain: String
        public var userAgent: String
        public var verified: Bool
        public var authenticatorType: String
        public var name: String

        public init(webauthnRegistrationId: String, domain: String, userAgent: String, verified: Bool, authenticatorType: String, name: String) {
            self.webauthnRegistrationId = webauthnRegistrationId
            self.domain = domain
            self.userAgent = userAgent
            self.verified = verified
            self.authenticatorType = authenticatorType
            self.name = name
        }
    }
}
