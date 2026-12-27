public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPGeoProperties: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var region: String
        public var country: String

        public init(city: String, region: String, country: String) {
            self.city = city
            self.region = region
            self.country = country
        }
    }
}
