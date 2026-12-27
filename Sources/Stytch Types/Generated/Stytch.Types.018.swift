public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchQuery: Hashable, Sendable, JSON.Coded {
        public var `operator`: Stytch.SearchQuery.Operator
        public var operands: [JSON]

        public init(operator: Stytch.SearchQuery.Operator, operands: [JSON]) {
            self.`operator` = `operator`
            self.operands = operands
        }
    }
}

extension Stytch.SearchQuery.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OR": .or
            case "AND": .and
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .or: "OR"
        case .and: "AND"
        case .other(let value): value
        }
    }
}

extension Stytch.SearchQuery {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case or
        case and
        case other(String)
    }
}
