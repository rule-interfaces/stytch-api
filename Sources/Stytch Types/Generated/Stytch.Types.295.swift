public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkProperties: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var asn: Stytch.ASNProperties
        public var ipGeolocation: Stytch.IPGeoProperties
        public var isProxy: Bool
        public var isVpn: Bool

        public init(ipAddress: String, asn: Stytch.ASNProperties, ipGeolocation: Stytch.IPGeoProperties, isProxy: Bool, isVpn: Bool) {
            self.ipAddress = ipAddress
            self.asn = asn
            self.ipGeolocation = ipGeolocation
            self.isProxy = isProxy
            self.isVpn = isVpn
        }
    }
}
