public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthProvider: Hashable, Sendable, JSON.Coded {
        public var providerType: String
        public var providerSubject: String
        public var profilePictureUrl: String
        public var locale: String
        public var oauthUserRegistrationId: String

        public init(providerType: String, providerSubject: String, profilePictureUrl: String, locale: String, oauthUserRegistrationId: String) {
            self.providerType = providerType
            self.providerSubject = providerSubject
            self.profilePictureUrl = profilePictureUrl
            self.locale = locale
            self.oauthUserRegistrationId = oauthUserRegistrationId
        }
    }
}
