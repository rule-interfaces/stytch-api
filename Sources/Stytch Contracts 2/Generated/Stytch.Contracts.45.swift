public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Stytch_Types

extension StytchContracts2.M2m.Clients.Secrets.Rotate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func create(clientId: String, _ request: JSON) async throws(Stytch.Failure) -> Stytch.M2MClientsSecretsRotateStartResponse
        }
    }
}

extension StytchContracts2.M2m.Clients.Secrets.Rotate.Start: HTTP.Interface {}

extension StytchContracts2.M2m.Clients.Secrets.Rotate.Start.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/m2m/clients"
        \.clientId
        "secrets/rotate/start"
        HTTP.Body.json(JSON.self)
    }
}
