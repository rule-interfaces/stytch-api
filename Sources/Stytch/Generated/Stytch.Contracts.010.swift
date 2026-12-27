public import JSON
import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate {
    public struct Cancel: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate {
    public var cancel: Stytch.Path.ConnectedApps.Client.Secrets.Rotate.Cancel { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.ConnectedApps.Client.Secrets.Rotate.Cancel {
    public func create(_ request: JSON) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsSecretsRotateCancelResponse {
        try await self.contract.connectedApps.clients.secrets.rotate.cancel.create(clientId: self.clientId, request)
    }
}
