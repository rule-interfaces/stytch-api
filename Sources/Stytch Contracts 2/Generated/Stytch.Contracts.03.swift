public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            func delete(emailId: String) async throws(Stytch.Failure) -> Stytch.UserDeleteEmailResponse
        }
    }
}

extension StytchContracts2.Users.Emails: HTTP.Interface {}

extension StytchContracts2.Users.Emails.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users/emails"
        \.emailId
    }
}
