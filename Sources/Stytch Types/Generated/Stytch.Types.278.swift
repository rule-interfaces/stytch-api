public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthRegistration: Hashable, Sendable, JSON.Coded {
        public var providerType: String
        public var providerSubject: String
        public var memberOauthRegistrationId: String
        public var profilePictureUrl: String?
        public var locale: String?

        public init(providerType: String, providerSubject: String, memberOauthRegistrationId: String, profilePictureUrl: String? = nil, locale: String? = nil) {
            self.providerType = providerType
            self.providerSubject = providerSubject
            self.memberOauthRegistrationId = memberOauthRegistrationId
            self.profilePictureUrl = profilePictureUrl
            self.locale = locale
        }
    }
}
