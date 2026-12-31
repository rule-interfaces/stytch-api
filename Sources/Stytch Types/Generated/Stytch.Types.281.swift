public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMRegistration: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var registrationId: String
        public var externalId: String?
        public var scimAttributes: Stytch.SCIMAttributes?

        @inline(never)
        public init(connectionId: String, registrationId: String, externalId: String? = nil, scimAttributes: Stytch.SCIMAttributes? = nil) {
            self.connectionId = connectionId
            self.registrationId = registrationId
            self.externalId = externalId
            self.scimAttributes = scimAttributes
        }
    }
}
