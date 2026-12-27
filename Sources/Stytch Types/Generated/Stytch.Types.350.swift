public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMAddress: Hashable, Sendable, JSON.Coded {
        public var formatted: String
        public var streetAddress: String
        public var locality: String
        public var region: String
        public var postalCode: String
        public var country: String
        public var type: String
        public var primary: Bool

        public init(formatted: String, streetAddress: String, locality: String, region: String, postalCode: String, country: String, type: String, primary: Bool) {
            self.formatted = formatted
            self.streetAddress = streetAddress
            self.locality = locality
            self.region = region
            self.postalCode = postalCode
            self.country = country
            self.type = type
            self.primary = primary
        }
    }
}
