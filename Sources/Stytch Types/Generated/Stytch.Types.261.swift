public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerdictReasonAction: Hashable, Sendable, JSON.Coded {
        public var verdictReason: String
        public var defaultAction: Stytch.VerdictReasonAction.DefaultAction
        public var overrideAction: Stytch.VerdictReasonAction.OverrideAction?
        public var overrideCreatedAt: String?
        public var overrideDescription: String?

        public init(
            verdictReason: String,
            defaultAction: Stytch.VerdictReasonAction.DefaultAction,
            overrideAction: Stytch.VerdictReasonAction.OverrideAction? = nil,
            overrideCreatedAt: String? = nil,
            overrideDescription: String? = nil
        ) {
            self.verdictReason = verdictReason
            self.defaultAction = defaultAction
            self.overrideAction = overrideAction
            self.overrideCreatedAt = overrideCreatedAt
            self.overrideDescription = overrideDescription
        }
    }
}

extension Stytch.VerdictReasonAction.DefaultAction {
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

extension Stytch.VerdictReasonAction.OverrideAction {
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

extension Stytch.VerdictReasonAction {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case other(String)
    }
}

extension Stytch.VerdictReasonAction {
    public enum OverrideAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case other(String)
    }
}
