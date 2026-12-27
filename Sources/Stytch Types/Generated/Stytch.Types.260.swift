public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var ruleType: Stytch.Rule.RuleType
        public var action: Stytch.Rule.Action
        public var createdAt: String
        public var visitorId: String?
        public var browserId: String?
        public var visitorFingerprint: String?
        public var browserFingerprint: String?
        public var hardwareFingerprint: String?
        public var networkFingerprint: String?
        public var cidrBlock: String?
        public var countryCode: String?
        public var asn: String?
        public var description: String?
        public var expiresAt: String?
        public var lastUpdatedAt: String?

        public init(
            ruleType: Stytch.Rule.RuleType,
            action: Stytch.Rule.Action,
            createdAt: String,
            visitorId: String? = nil,
            browserId: String? = nil,
            visitorFingerprint: String? = nil,
            browserFingerprint: String? = nil,
            hardwareFingerprint: String? = nil,
            networkFingerprint: String? = nil,
            cidrBlock: String? = nil,
            countryCode: String? = nil,
            asn: String? = nil,
            description: String? = nil,
            expiresAt: String? = nil,
            lastUpdatedAt: String? = nil
        ) {
            self.ruleType = ruleType
            self.action = action
            self.createdAt = createdAt
            self.visitorId = visitorId
            self.browserId = browserId
            self.visitorFingerprint = visitorFingerprint
            self.browserFingerprint = browserFingerprint
            self.hardwareFingerprint = hardwareFingerprint
            self.networkFingerprint = networkFingerprint
            self.cidrBlock = cidrBlock
            self.countryCode = countryCode
            self.asn = asn
            self.description = description
            self.expiresAt = expiresAt
            self.lastUpdatedAt = lastUpdatedAt
        }
    }
}

extension Stytch.Rule.RuleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISITOR_ID": .visitorId
            case "BROWSER_ID": .browserId
            case "VISITOR_FINGERPRINT": .visitorFingerprint
            case "BROWSER_FINGERPRINT": .browserFingerprint
            case "HARDWARE_FINGERPRINT": .hardwareFingerprint
            case "NETWORK_FINGERPRINT": .networkFingerprint
            case "CIDR_BLOCK": .cidrBlock
            case "ASN": .asn
            case "COUNTRY_CODE": .countryCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visitorId: "VISITOR_ID"
        case .browserId: "BROWSER_ID"
        case .visitorFingerprint: "VISITOR_FINGERPRINT"
        case .browserFingerprint: "BROWSER_FINGERPRINT"
        case .hardwareFingerprint: "HARDWARE_FINGERPRINT"
        case .networkFingerprint: "NETWORK_FINGERPRINT"
        case .cidrBlock: "CIDR_BLOCK"
        case .asn: "ASN"
        case .countryCode: "COUNTRY_CODE"
        case .other(let value): value
        }
    }
}

extension Stytch.Rule.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "CHALLENGE": .challenge
            case "BLOCK": .block
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .challenge: "CHALLENGE"
        case .block: "BLOCK"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Stytch.Rule {
    public enum RuleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visitorId
        case browserId
        case visitorFingerprint
        case browserFingerprint
        case hardwareFingerprint
        case networkFingerprint
        case cidrBlock
        case asn
        case countryCode
        case other(String)
    }
}

extension Stytch.Rule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case none
        case other(String)
    }
}
