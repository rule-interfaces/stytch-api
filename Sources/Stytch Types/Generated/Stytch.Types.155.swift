public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudRulesSetResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var action: Stytch.FraudRulesSetResponse.Action
        public var statusCode: Int32
        public var visitorId: String?
        public var browserId: String?
        public var visitorFingerprint: String?
        public var browserFingerprint: String?
        public var hardwareFingerprint: String?
        public var networkFingerprint: String?
        public var expiresAt: String?
        public var cidrBlock: String?
        public var countryCode: String?
        public var asn: String?

        public init(
            requestId: String,
            action: Stytch.FraudRulesSetResponse.Action,
            statusCode: Int32,
            visitorId: String? = nil,
            browserId: String? = nil,
            visitorFingerprint: String? = nil,
            browserFingerprint: String? = nil,
            hardwareFingerprint: String? = nil,
            networkFingerprint: String? = nil,
            expiresAt: String? = nil,
            cidrBlock: String? = nil,
            countryCode: String? = nil,
            asn: String? = nil
        ) {
            self.requestId = requestId
            self.action = action
            self.statusCode = statusCode
            self.visitorId = visitorId
            self.browserId = browserId
            self.visitorFingerprint = visitorFingerprint
            self.browserFingerprint = browserFingerprint
            self.hardwareFingerprint = hardwareFingerprint
            self.networkFingerprint = networkFingerprint
            self.expiresAt = expiresAt
            self.cidrBlock = cidrBlock
            self.countryCode = countryCode
            self.asn = asn
        }
    }
}

extension Stytch.FraudRulesSetResponse.Action {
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

extension Stytch.FraudRulesSetResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case none
        case other(String)
    }
}
