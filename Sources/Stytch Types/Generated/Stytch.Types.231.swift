public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceInfo: Hashable, Sendable, JSON.Coded {
        public var visitorId: String
        public var visitorIdDetails: Stytch.DeviceAttributeDetails?
        public var ipAddress: String?
        public var ipAddressDetails: Stytch.DeviceAttributeDetails?
        public var ipGeoCity: String?
        public var ipGeoRegion: String?
        public var ipGeoCountry: String?
        public var ipGeoCountryDetails: Stytch.DeviceAttributeDetails?

        public init(
            visitorId: String,
            visitorIdDetails: Stytch.DeviceAttributeDetails? = nil,
            ipAddress: String? = nil,
            ipAddressDetails: Stytch.DeviceAttributeDetails? = nil,
            ipGeoCity: String? = nil,
            ipGeoRegion: String? = nil,
            ipGeoCountry: String? = nil,
            ipGeoCountryDetails: Stytch.DeviceAttributeDetails? = nil
        ) {
            self.visitorId = visitorId
            self.visitorIdDetails = visitorIdDetails
            self.ipAddress = ipAddress
            self.ipAddressDetails = ipAddressDetails
            self.ipGeoCity = ipGeoCity
            self.ipGeoRegion = ipGeoRegion
            self.ipGeoCountry = ipGeoCountry
            self.ipGeoCountryDetails = ipGeoCountryDetails
        }
    }
}
