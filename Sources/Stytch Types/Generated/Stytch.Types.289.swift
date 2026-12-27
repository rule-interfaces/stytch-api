public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct X509Certificate: Hashable, Sendable, JSON.Coded {
        public var certificateId: String
        public var certificate: String
        public var issuer: String
        public var createdAt: String?
        public var expiresAt: String?
        public var updatedAt: String?

        public init(certificateId: String, certificate: String, issuer: String, createdAt: String? = nil, expiresAt: String? = nil, updatedAt: String? = nil) {
            self.certificateId = certificateId
            self.certificate = certificate
            self.issuer = issuer
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.updatedAt = updatedAt
        }
    }
}
