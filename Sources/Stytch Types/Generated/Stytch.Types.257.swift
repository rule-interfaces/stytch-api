public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fingerprints: Hashable, Sendable, JSON.Coded {
        public var networkFingerprint: String
        public var hardwareFingerprint: String
        public var browserFingerprint: String
        public var visitorFingerprint: String
        public var visitorId: String?
        public var browserId: String?

        public init(networkFingerprint: String, hardwareFingerprint: String, browserFingerprint: String, visitorFingerprint: String, visitorId: String? = nil, browserId: String? = nil) {
            self.networkFingerprint = networkFingerprint
            self.hardwareFingerprint = hardwareFingerprint
            self.browserFingerprint = browserFingerprint
            self.visitorFingerprint = visitorFingerprint
            self.visitorId = visitorId
            self.browserId = browserId
        }
    }
}
