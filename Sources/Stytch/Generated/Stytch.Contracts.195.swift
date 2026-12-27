public import JSON
public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.M2m {
    public struct Client: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.M2m {
    public func client(_ clientId: String) -> Stytch.Path.M2m.Client { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.M2m.Client {
    public func get() async throws(Stytch.Failure) -> Stytch.M2MClientsGetResponse { try await self.contract.m2m.clients.get(clientId: self.clientId) }

    public func update(
        clientName: String? = nil,
        clientDescription: String? = nil,
        status: StytchContracts2.M2m.Clients.Request.Update.Status? = nil,
        scopes: [String]? = nil,
        trustedMetadata: JSON? = nil
    ) async throws(Stytch.Failure) -> Stytch.M2MClientsUpdateResponse {
        try await self.contract.m2m.clients.update(
            clientId: self.clientId,
            StytchContracts2.M2m.Clients.Request.Update(clientName: clientName, clientDescription: clientDescription, status: status, scopes: scopes, trustedMetadata: trustedMetadata)
        )
    }

    public func delete() async throws(Stytch.Failure) -> Stytch.M2MClientsDeleteResponse { try await self.contract.m2m.clients.delete(clientId: self.clientId) }
}
