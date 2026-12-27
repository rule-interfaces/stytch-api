public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate {
    public var start: Stytch.Path.ConnectedApps.Client.Secrets.Rotate.Start { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate.Start {
    public func create(_ request: JSON) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSecretsRotateStartResponse {
        try await self.contract.connectedApps.clients.secrets.rotate.start.create(clientId: self.clientId, request)
    }
}
