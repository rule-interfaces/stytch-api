public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var create: StytchContracts1.B2b.Discovery.Organizations.Create { get }
            func list(_ request: StytchContracts1.B2b.Discovery.Organizations.Request.List) async throws(Stytch.Failure) -> Stytch.DiscoveryListResponse
        }
    }
}

extension StytchContracts1.B2b.Discovery.Organizations: HTTP.Interface {}

extension StytchContracts1.B2b.Discovery.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/discovery/organizations"
        HTTP.Body.json(StytchContracts1.B2b.Discovery.Organizations.Request.List.self)
    }
}

extension StytchContracts1.B2b.Discovery.Organizations {
    public enum Request {}
}

extension StytchContracts1.B2b.Discovery.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var intermediateSessionToken: String?
        public var sessionToken: String?
        public var sessionJwt: String?

        public init(intermediateSessionToken: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) {
            self.intermediateSessionToken = intermediateSessionToken
            self.sessionToken = sessionToken
            self.sessionJwt = sessionJwt
        }
    }
}
