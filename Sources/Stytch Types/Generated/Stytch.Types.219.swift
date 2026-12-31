public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Member: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var memberId: String
        public var emailAddress: String
        public var status: String
        public var name: String
        public var ssoRegistrations: [Stytch.SSORegistration]
        public var isBreakglass: Bool
        public var memberPasswordId: String
        public var oauthRegistrations: [Stytch.OAuthRegistration]
        public var emailAddressVerified: Bool
        public var mfaPhoneNumberVerified: Bool
        public var isAdmin: Bool
        public var totpRegistrationId: String
        public var retiredEmailAddresses: [Stytch.RetiredEmail]
        public var isLocked: Bool
        public var mfaEnrolled: Bool
        public var mfaPhoneNumber: String
        public var defaultMfaMethod: String
        public var roles: [Stytch.MemberRole]
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var createdAt: String?
        public var updatedAt: String?
        public var scimRegistration: Stytch.SCIMRegistration?
        public var externalId: String?
        public var lockCreatedAt: String?
        public var lockExpiresAt: String?

        @inline(never)
        public init(
            organizationId: String,
            memberId: String,
            emailAddress: String,
            status: String,
            name: String,
            ssoRegistrations: [Stytch.SSORegistration],
            isBreakglass: Bool,
            memberPasswordId: String,
            oauthRegistrations: [Stytch.OAuthRegistration],
            emailAddressVerified: Bool,
            mfaPhoneNumberVerified: Bool,
            isAdmin: Bool,
            totpRegistrationId: String,
            retiredEmailAddresses: [Stytch.RetiredEmail],
            isLocked: Bool,
            mfaEnrolled: Bool,
            mfaPhoneNumber: String,
            defaultMfaMethod: String,
            roles: [Stytch.MemberRole],
            trustedMetadata: JSON? = nil,
            untrustedMetadata: JSON? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            scimRegistration: Stytch.SCIMRegistration? = nil,
            externalId: String? = nil,
            lockCreatedAt: String? = nil,
            lockExpiresAt: String? = nil
        ) {
            self.organizationId = organizationId
            self.memberId = memberId
            self.emailAddress = emailAddress
            self.status = status
            self.name = name
            self.ssoRegistrations = ssoRegistrations
            self.isBreakglass = isBreakglass
            self.memberPasswordId = memberPasswordId
            self.oauthRegistrations = oauthRegistrations
            self.emailAddressVerified = emailAddressVerified
            self.mfaPhoneNumberVerified = mfaPhoneNumberVerified
            self.isAdmin = isAdmin
            self.totpRegistrationId = totpRegistrationId
            self.retiredEmailAddresses = retiredEmailAddresses
            self.isLocked = isLocked
            self.mfaEnrolled = mfaEnrolled
            self.mfaPhoneNumber = mfaPhoneNumber
            self.defaultMfaMethod = defaultMfaMethod
            self.roles = roles
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.scimRegistration = scimRegistration
            self.externalId = externalId
            self.lockCreatedAt = lockCreatedAt
            self.lockExpiresAt = lockExpiresAt
        }
    }
}
