public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainInformation: Hashable, Sendable, JSON.Coded {
        public var hasMxOrARecord: Bool
        public var isDisposableDomain: Bool

        public init(hasMxOrARecord: Bool, isDisposableDomain: Bool) {
            self.hasMxOrARecord = hasMxOrARecord
            self.isDisposableDomain = isDisposableDomain
        }
    }
}
