public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Set: StytchContracts2.Rules.Set.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Rules.Set.Request.Create) async throws(Stytch.Failure) -> Stytch.FraudRulesSetResponse
        }
    }
}

extension StytchContracts2.Rules.Set: HTTP.Interface {}

extension StytchContracts2.Rules.Set.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/rules/set"
        HTTP.Body.json(StytchContracts2.Rules.Set.Request.Create.self)
        HTTP.Target.Origin("https://telemetry.stytch.com")
    }
}

extension StytchContracts2.Rules.Set {
    public enum Request {}
}

extension StytchContracts2.Rules.Set.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: StytchContracts2.Rules.Set.Request.Create.Action
        public var visitorId: String?
        public var browserId: String?
        public var visitorFingerprint: String?
        public var browserFingerprint: String?
        public var hardwareFingerprint: String?
        public var networkFingerprint: String?
        public var expiresInMinutes: Int32?
        public var description: String?
        public var cidrBlock: String?
        public var countryCode: String?
        public var asn: String?

        public init(
            action: StytchContracts2.Rules.Set.Request.Create.Action,
            visitorId: String? = nil,
            browserId: String? = nil,
            visitorFingerprint: String? = nil,
            browserFingerprint: String? = nil,
            hardwareFingerprint: String? = nil,
            networkFingerprint: String? = nil,
            expiresInMinutes: Int32? = nil,
            description: String? = nil,
            cidrBlock: String? = nil,
            countryCode: String? = nil,
            asn: String? = nil
        ) {
            self.action = action
            self.visitorId = visitorId
            self.browserId = browserId
            self.visitorFingerprint = visitorFingerprint
            self.browserFingerprint = browserFingerprint
            self.hardwareFingerprint = hardwareFingerprint
            self.networkFingerprint = networkFingerprint
            self.expiresInMinutes = expiresInMinutes
            self.description = description
            self.cidrBlock = cidrBlock
            self.countryCode = countryCode
            self.asn = asn
        }
    }
}

extension StytchContracts2.Rules.Set.Request.Create.Action {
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

extension StytchContracts2.Rules.Set.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case none
        case other(String)
    }
}
