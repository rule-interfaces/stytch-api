public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGetResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var userId: String
        public var emails: [Stytch.Email]
        public var status: String
        public var phoneNumbers: [Stytch.PhoneNumber]
        public var webauthnRegistrations: [Stytch.WebAuthnRegistration]
        public var providers: [Stytch.OAuthProvider]
        public var totps: [Stytch.UserTOTP]
        public var cryptoWallets: [Stytch.CryptoWallet]
        public var biometricRegistrations: [Stytch.BiometricRegistration]
        public var isLocked: Bool
        public var roles: [String]
        public var statusCode: Int32
        public var name: Stytch.Name?
        public var createdAt: String?
        public var password: Stytch.Password?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var externalId: String?
        public var lockCreatedAt: String?
        public var lockExpiresAt: String?

        public init(
            requestId: String,
            userId: String,
            emails: [Stytch.Email],
            status: String,
            phoneNumbers: [Stytch.PhoneNumber],
            webauthnRegistrations: [Stytch.WebAuthnRegistration],
            providers: [Stytch.OAuthProvider],
            totps: [Stytch.UserTOTP],
            cryptoWallets: [Stytch.CryptoWallet],
            biometricRegistrations: [Stytch.BiometricRegistration],
            isLocked: Bool,
            roles: [String],
            statusCode: Int32,
            name: Stytch.Name? = nil,
            createdAt: String? = nil,
            password: Stytch.Password? = nil,
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            externalId: String? = nil,
            lockCreatedAt: String? = nil,
            lockExpiresAt: String? = nil
        ) {
            self.requestId = requestId
            self.userId = userId
            self.emails = emails
            self.status = status
            self.phoneNumbers = phoneNumbers
            self.webauthnRegistrations = webauthnRegistrations
            self.providers = providers
            self.totps = totps
            self.cryptoWallets = cryptoWallets
            self.biometricRegistrations = biometricRegistrations
            self.isLocked = isLocked
            self.roles = roles
            self.statusCode = statusCode
            self.name = name
            self.createdAt = createdAt
            self.password = password
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.externalId = externalId
            self.lockCreatedAt = lockCreatedAt
            self.lockExpiresAt = lockExpiresAt
        }
    }
}
