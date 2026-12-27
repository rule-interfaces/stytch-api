public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerdictReasonOverride: Hashable, Sendable, JSON.Coded {
        public var verdictReason: String
        public var overrideAction: Stytch.VerdictReasonOverride.OverrideAction

        public init(verdictReason: String, overrideAction: Stytch.VerdictReasonOverride.OverrideAction) {
            self.verdictReason = verdictReason
            self.overrideAction = overrideAction
        }
    }
}

extension Stytch.VerdictReasonOverride.OverrideAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "CHALLENGE": .challenge
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .challenge: "CHALLENGE"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Stytch.VerdictReasonOverride {
    public enum OverrideAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case other(String)
    }
}
