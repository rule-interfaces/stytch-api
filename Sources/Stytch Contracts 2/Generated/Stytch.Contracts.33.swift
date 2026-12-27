public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.VerdictReasons {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Override: Override.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.VerdictReasons.Override.Request.Create) async throws(Stytch.Failure) -> Stytch.FraudVerdictReasonsOverrideResponse
        }
    }
}

extension StytchContracts2.VerdictReasons.Override: HTTP.Interface {}

extension StytchContracts2.VerdictReasons.Override.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/verdict_reasons/override"
        HTTP.Body.json(StytchContracts2.VerdictReasons.Override.Request.Create.self)
        HTTP.Target.Origin("https://telemetry.stytch.com")
    }
}

extension StytchContracts2.VerdictReasons.Override {
    public enum Request {}
}

extension StytchContracts2.VerdictReasons.Override.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var verdictReason: String
        public var overrideAction: StytchContracts2.VerdictReasons.Override.Request.Create.OverrideAction
        public var overrideDescription: String?

        public init(verdictReason: String, overrideAction: StytchContracts2.VerdictReasons.Override.Request.Create.OverrideAction, overrideDescription: String? = nil) {
            self.verdictReason = verdictReason
            self.overrideAction = overrideAction
            self.overrideDescription = overrideDescription
        }
    }
}

extension StytchContracts2.VerdictReasons.Override.Request.Create.OverrideAction {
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

extension StytchContracts2.VerdictReasons.Override.Request.Create {
    public enum OverrideAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case challenge
        case block
        case none
        case other(String)
    }
}
