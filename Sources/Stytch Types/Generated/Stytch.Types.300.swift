public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMAttributes: Hashable, Sendable, JSON.Coded {
        public var userName: String
        public var id: String
        public var externalId: String
        public var active: Bool
        public var groups: [Stytch.SCIMAttributesGroup]
        public var displayName: String
        public var nickName: String
        public var profileUrl: String
        public var userType: String
        public var title: String
        public var preferredLanguage: String
        public var locale: String
        public var timezone: String
        public var emails: [Stytch.SCIMEmail]
        public var phoneNumbers: [Stytch.SCIMPhoneNumber]
        public var addresses: [Stytch.SCIMAddress]
        public var ims: [Stytch.SCIMIMs]
        public var photos: [Stytch.SCIMPhoto]
        public var entitlements: [Stytch.SCIMEntitlement]
        public var roles: [Stytch.SCIMRole]
        public var x509certificates: [Stytch.SCIMX509Certificate]
        public var name: Stytch.SCIMName?
        public var enterpriseExtension: Stytch.SCIMEnterpriseExtension?

        public init(
            userName: String,
            id: String,
            externalId: String,
            active: Bool,
            groups: [Stytch.SCIMAttributesGroup],
            displayName: String,
            nickName: String,
            profileUrl: String,
            userType: String,
            title: String,
            preferredLanguage: String,
            locale: String,
            timezone: String,
            emails: [Stytch.SCIMEmail],
            phoneNumbers: [Stytch.SCIMPhoneNumber],
            addresses: [Stytch.SCIMAddress],
            ims: [Stytch.SCIMIMs],
            photos: [Stytch.SCIMPhoto],
            entitlements: [Stytch.SCIMEntitlement],
            roles: [Stytch.SCIMRole],
            x509certificates: [Stytch.SCIMX509Certificate],
            name: Stytch.SCIMName? = nil,
            enterpriseExtension: Stytch.SCIMEnterpriseExtension? = nil
        ) {
            self.userName = userName
            self.id = id
            self.externalId = externalId
            self.active = active
            self.groups = groups
            self.displayName = displayName
            self.nickName = nickName
            self.profileUrl = profileUrl
            self.userType = userType
            self.title = title
            self.preferredLanguage = preferredLanguage
            self.locale = locale
            self.timezone = timezone
            self.emails = emails
            self.phoneNumbers = phoneNumbers
            self.addresses = addresses
            self.ims = ims
            self.photos = photos
            self.entitlements = entitlements
            self.roles = roles
            self.x509certificates = x509certificates
            self.name = name
            self.enterpriseExtension = enterpriseExtension
        }
    }
}
