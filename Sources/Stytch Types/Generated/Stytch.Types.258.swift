public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verdict: Hashable, Sendable, JSON.Coded {
        public var action: Stytch.Verdict.Action
        public var reasons: [String]
        public var detectedDeviceType: String
        public var isAuthenticDevice: Bool
        public var verdictReasonOverrides: [Stytch.VerdictReasonOverride]
        public var ruleMatchType: Stytch.Verdict.RuleMatchType?
        public var ruleMatchIdentifier: String?

        public init(
            action: Stytch.Verdict.Action,
            reasons: [String],
            detectedDeviceType: String,
            isAuthenticDevice: Bool,
            verdictReasonOverrides: [Stytch.VerdictReasonOverride],
            ruleMatchType: Stytch.Verdict.RuleMatchType? = nil,
            ruleMatchIdentifier: String? = nil
        ) {
            self.action = action
            self.reasons = reasons
            self.detectedDeviceType = detectedDeviceType
            self.isAuthenticDevice = isAuthenticDevice
            self.verdictReasonOverrides = verdictReasonOverrides
            self.ruleMatchType = ruleMatchType
            self.ruleMatchIdentifier = ruleMatchIdentifier
        }
    }
}

extension Stytch.Verdict.Action {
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

extension Stytch.Verdict.RuleMatchType {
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

extension Stytch.Verdict {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case other(String)
    }
}

extension Stytch.Verdict {
    public enum RuleMatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
