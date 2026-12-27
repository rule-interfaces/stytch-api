public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Stytch_Types

extension StytchContracts1.ConnectedApps.Clients.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Start { get }
            var cancel: StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Cancel { get }
            func create(clientId: String, _ request: JSON) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSecretsRotateResponse
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Secrets.Rotate: HTTP.Interface {}

extension StytchContracts1.ConnectedApps.Clients.Secrets.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/connected_apps/clients"
        \.clientId
        "secrets/rotate"
        HTTP.Body.json(JSON.self)
    }
}
