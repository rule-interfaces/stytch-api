public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Stytch_Types

extension StytchContracts2.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedApps: ConnectedApps.Interface, Sendable {
        public protocol Interface {
            func get(userId: String) async throws(Stytch.Failure) -> Stytch.UserConnectedAppsResponse
            func revoke(userId: String, connectedAppId: String, _ request: JSON) async throws(Stytch.Failure) -> Stytch.UserRevokeResponse
        }
    }
}

extension StytchContracts2.Users.ConnectedApps: HTTP.Interface {}

extension StytchContracts2.Users.ConnectedApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "connected_apps"
    }
}

extension StytchContracts2.Users.ConnectedApps.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "connected_apps"
        \.connectedAppId
        "revoke"
        HTTP.Body.json(JSON.self)
    }
}
