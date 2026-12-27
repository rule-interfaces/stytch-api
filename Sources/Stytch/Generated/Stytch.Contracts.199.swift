public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.M2m.Client.Secrets.Rotate {
    public struct Cancel: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.M2m.Client.Secrets.Rotate {
    public var cancel: Stytch.Path.M2m.Client.Secrets.Rotate.Cancel { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.M2m.Client.Secrets.Rotate.Cancel {
    public func create(_ request: JSON) async throws(Stytch.Failure) -> Stytch.M2MClientsSecretsRotateCancelResponse {
        try await self.contract.m2m.clients.secrets.rotate.cancel.create(clientId: self.clientId, request)
    }
}
