public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.ConnectedApps.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.ConnectedApps.Clients.Search.Request.Create) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSearchResponse
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Search: HTTP.Interface {}

extension StytchContracts1.ConnectedApps.Clients.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connected_apps/clients/search"
        HTTP.Body.json(StytchContracts1.ConnectedApps.Clients.Search.Request.Create.self)
    }
}

extension StytchContracts1.ConnectedApps.Clients.Search {
    public enum Request {}
}

extension StytchContracts1.ConnectedApps.Clients.Search.Request {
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
