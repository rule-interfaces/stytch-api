public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnCredential: Hashable, Sendable, JSON.Coded {
        public var credentialId: String
        public var webauthnRegistrationId: String
        public var type: String
        public var publicKey: String

        public init(credentialId: String, webauthnRegistrationId: String, type: String, publicKey: String) {
            self.credentialId = credentialId
            self.webauthnRegistrationId = webauthnRegistrationId
            self.type = type
            self.publicKey = publicKey
        }
    }
}
