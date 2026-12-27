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
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Rules.List.Request.Create) async throws(Stytch.Failure) -> Stytch.FraudRulesListResponse
        }
    }
}

extension StytchContracts2.Rules.List: HTTP.Interface {}

extension StytchContracts2.Rules.List.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/rules/list"
        HTTP.Body.json(StytchContracts2.Rules.List.Request.Create.self)
        HTTP.Target.Origin("https://telemetry.stytch.com")
    }
}

extension StytchContracts2.Rules.List {
    public enum Request {}
}

extension StytchContracts2.Rules.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var limit: Int32?

        public init(cursor: String? = nil, limit: Int32? = nil) {
            self.cursor = cursor
            self.limit = limit
        }
    }
}
