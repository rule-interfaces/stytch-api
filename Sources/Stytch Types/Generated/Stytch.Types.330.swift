public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLSSOFactor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var providerId: String
        public var externalId: String

        public init(id: String, providerId: String, externalId: String) {
            self.id = id
            self.providerId = providerId
            self.externalId = externalId
        }
    }
}
