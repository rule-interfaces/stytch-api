public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.MagicLinks.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeInvite: RevokeInvite.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.MagicLinks.Email.RevokeInvite.Request.Create) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailRevokeInviteResponse
        }
    }
}

extension StytchContracts2.MagicLinks.Email.RevokeInvite: HTTP.Interface {}

extension StytchContracts2.MagicLinks.Email.RevokeInvite.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/magic_links/email/revoke_invite"
        HTTP.Body.json(StytchContracts2.MagicLinks.Email.RevokeInvite.Request.Create.self)
    }
}

extension StytchContracts2.MagicLinks.Email.RevokeInvite {
    public enum Request {}
}

extension StytchContracts2.MagicLinks.Email.RevokeInvite.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
