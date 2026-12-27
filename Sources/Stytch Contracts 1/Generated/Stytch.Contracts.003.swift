public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Stytch_Types

extension StytchContracts1.ConnectedApps.Clients.Secrets.Rotate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(clientId: String, _ request: JSON) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSecretsRotateCancelResponse
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Cancel: HTTP.Interface {}

extension StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Cancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connected_apps/clients"
        \.clientId
        "secrets/rotate/cancel"
        HTTP.Body.json(JSON.self)
    }
}
