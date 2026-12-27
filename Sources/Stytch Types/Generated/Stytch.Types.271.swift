public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectMetric: Hashable, Sendable, JSON.Coded {
        public var metricType: Stytch.ProjectMetric.MetricType
        public var count: Int32

        public init(metricType: Stytch.ProjectMetric.MetricType, count: Int32) {
            self.metricType = metricType
            self.count = count
        }
    }
}

extension Stytch.ProjectMetric.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "USER_COUNT": .userCount
            case "ORGANIZATION_COUNT": .organizationCount
            case "MEMBER_COUNT": .memberCount
            case "M2M_CLIENT_COUNT": .m2mClientCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .userCount: "USER_COUNT"
        case .organizationCount: "ORGANIZATION_COUNT"
        case .memberCount: "MEMBER_COUNT"
        case .m2mClientCount: "M2M_CLIENT_COUNT"
        case .other(let value): value
        }
    }
}

extension Stytch.ProjectMetric {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case userCount
        case organizationCount
        case memberCount
        case m2mClientCount
        case other(String)
    }
}
