public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecoveryCodeFactor: Hashable, Sendable, JSON.Coded {
        public var totpRecoveryCodeId: String

        public init(totpRecoveryCodeId: String) {
            self.totpRecoveryCodeId = totpRecoveryCodeId
        }
    }
}
