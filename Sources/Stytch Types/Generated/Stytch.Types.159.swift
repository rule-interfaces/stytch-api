public import JSON
public import JSON_Macros

extension Stytch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FraudEmailRiskResponse: Hashable, Sendable, JSON.Coded {
        public var requestId: String
        public var addressInformation: Stytch.AddressInformation
        public var domainInformation: Stytch.DomainInformation
        public var action: Stytch.FraudEmailRiskResponse.Action
        public var riskScore: Int32
        public var statusCode: Int32

        public init(
            requestId: String,
            addressInformation: Stytch.AddressInformation,
            domainInformation: Stytch.DomainInformation,
            action: Stytch.FraudEmailRiskResponse.Action,
            riskScore: Int32,
            statusCode: Int32
        ) {
            self.requestId = requestId
            self.addressInformation = addressInformation
            self.domainInformation = domainInformation
            self.action = action
            self.riskScore = riskScore
            self.statusCode = statusCode
        }
    }
}

extension Stytch.FraudEmailRiskResponse.Action {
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

extension Stytch.FraudEmailRiskResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case other(String)
    }
}
