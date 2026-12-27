public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchUsersQuery: Hashable, Sendable, JSON.Coded {
        public var `operator`: Stytch.SearchUsersQuery.Operator
        public var operands: [JSON]

        public init(operator: Stytch.SearchUsersQuery.Operator, operands: [JSON]) {
            self.`operator` = `operator`
            self.operands = operands
        }
    }
}

extension Stytch.SearchUsersQuery.Operator {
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

extension Stytch.SearchUsersQuery {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case or
        case and
        case other(String)
    }
}
