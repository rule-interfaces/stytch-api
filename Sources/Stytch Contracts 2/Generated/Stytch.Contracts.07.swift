public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Totps: Totps.Interface, Sendable {
        public protocol Interface {
            func delete(totpId: String) async throws(Stytch.Failure) -> Stytch.UserDeleteTOTPResponse
        }
    }
}

extension StytchContracts2.Users.Totps: HTTP.Interface {}

extension StytchContracts2.Users.Totps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users/totps"
        \.totpId
    }
}
