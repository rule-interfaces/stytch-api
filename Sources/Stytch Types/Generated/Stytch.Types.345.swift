public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASNProperties: Hashable, Sendable, JSON.Coded {
        public var asn: String
        public var name: String
        public var network: String

        public init(asn: String, name: String, network: String) {
            self.asn = asn
            self.name = name
            self.network = network
        }
    }
}
