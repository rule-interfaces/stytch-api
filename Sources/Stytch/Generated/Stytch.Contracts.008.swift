public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.ConnectedApps.Client.Secrets {
    public struct Rotate: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.ConnectedApps.Client.Secrets {
    public var rotate: Stytch.Path.ConnectedApps.Client.Secrets.Rotate { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate {
    public func create(_ request: JSON) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSecretsRotateResponse {
        try await self.contract.connectedApps.clients.secrets.rotate.create(clientId: self.clientId, request)
    }
}
