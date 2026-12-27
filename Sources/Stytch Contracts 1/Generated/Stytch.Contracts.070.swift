public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.MagicLinks.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksDiscoveryAuthenticateResponse
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Discovery.Authenticate: HTTP.Interface {}

extension StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/magic_links/discovery/authenticate"
        HTTP.Body.json(StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.MagicLinks.Discovery.Authenticate {
    public enum Request {}
}

extension StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var discoveryMagicLinksToken: String
        public var pkceCodeVerifier: String?

        public init(discoveryMagicLinksToken: String, pkceCodeVerifier: String? = nil) {
            self.discoveryMagicLinksToken = discoveryMagicLinksToken
            self.pkceCodeVerifier = pkceCodeVerifier
        }
    }
}
