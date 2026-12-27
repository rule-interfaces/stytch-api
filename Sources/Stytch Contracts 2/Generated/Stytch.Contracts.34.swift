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
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.VerdictReasons.List.Request.Create) async throws(Stytch.Failure) -> Stytch.FraudVerdictReasonsListResponse
        }
    }
}

extension StytchContracts2.VerdictReasons.List: HTTP.Interface {}

extension StytchContracts2.VerdictReasons.List.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/verdict_reasons/list"
        HTTP.Body.json(StytchContracts2.VerdictReasons.List.Request.Create.self)
        HTTP.Target.Origin("https://telemetry.stytch.com")
    }
}

extension StytchContracts2.VerdictReasons.List {
    public enum Request {}
}

extension StytchContracts2.VerdictReasons.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var overridesOnly: Bool?

        public init(overridesOnly: Bool? = nil) {
            self.overridesOnly = overridesOnly
        }
    }
}
