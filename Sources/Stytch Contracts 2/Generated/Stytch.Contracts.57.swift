public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MagicLinks: MagicLinks.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.MagicLinks.Authenticate { get }
            var email: StytchContracts2.MagicLinks.Email { get }
            func create(_ request: StytchContracts2.MagicLinks.Request.Create) async throws(Stytch.Failure) -> Stytch.MagicCreateResponse
        }
    }
}

extension StytchContracts2.MagicLinks: HTTP.Interface {}

extension StytchContracts2.MagicLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/magic_links"
        HTTP.Body.json(StytchContracts2.MagicLinks.Request.Create.self)
    }
}

extension StytchContracts2.MagicLinks {
    public enum Request {}
}

extension StytchContracts2.MagicLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var expirationMinutes: Int32?
        public var attributes: Stytch.Attributes?

        public init(userId: String, expirationMinutes: Int32? = nil, attributes: Stytch.Attributes? = nil) {
            self.userId = userId
            self.expirationMinutes = expirationMinutes
            self.attributes = attributes
        }
    }
}
