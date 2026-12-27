public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSORegistration: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var externalId: String
        public var registrationId: String
        public var ssoAttributes: JSON?

        public init(connectionId: String, externalId: String, registrationId: String, ssoAttributes: JSON? = nil) {
            self.connectionId = connectionId
            self.externalId = externalId
            self.registrationId = registrationId
            self.ssoAttributes = ssoAttributes
        }
    }
}
