public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Stytch_Types

extension StytchContracts2.M2m.Clients.Secrets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts2.M2m.Clients.Secrets.Rotate.Start { get }
            var cancel: StytchContracts2.M2m.Clients.Secrets.Rotate.Cancel { get }
            func create(clientId: String, _ request: JSON) async throws(Stytch.Failure) -> Stytch.M2MClientsSecretsRotateResponse
        }
    }
}

extension StytchContracts2.M2m.Clients.Secrets.Rotate: HTTP.Interface {}

extension StytchContracts2.M2m.Clients.Secrets.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/m2m/clients"
        \.clientId
        "secrets/rotate"
        HTTP.Body.json(JSON.self)
    }
}
