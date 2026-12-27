public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAttributeDetails: Hashable, Sendable, JSON.Coded {
        public var isNew: Bool
        public var firstSeenAt: String?
        public var lastSeenAt: String?

        public init(isNew: Bool, firstSeenAt: String? = nil, lastSeenAt: String? = nil) {
            self.isNew = isNew
            self.firstSeenAt = firstSeenAt
            self.lastSeenAt = lastSeenAt
        }
    }
}
