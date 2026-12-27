public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.M2m.Client.Secrets.Rotate {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.M2m.Client.Secrets.Rotate {
    public var start: Stytch.Path.M2m.Client.Secrets.Rotate.Start { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.M2m.Client.Secrets.Rotate.Start {
    public func create(_ request: JSON) async throws(Stytch.Failure) -> Stytch.M2MClientsSecretsRotateStartResponse {
        try await self.contract.m2m.clients.secrets.rotate.start.create(clientId: self.clientId, request)
    }
}
