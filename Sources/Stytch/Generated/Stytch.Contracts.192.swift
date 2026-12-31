public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.M2m {
    public struct Clients: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.M2m {
    public var clients: Stytch.Path.M2m.Clients { .init(contract: contract) }
}

extension Stytch.Path.M2m.Clients {
    public func create(
        scopes: [String],
        clientId: String? = nil,
        clientSecret: String? = nil,
        clientName: String? = nil,
        clientDescription: String? = nil,
        trustedMetadata: JSON? = nil
    ) async throws(Stytch.Failure) -> Stytch.M2MClientsCreateResponse {
        try await self.contract.m2m.clients.create(
            StytchContracts2.M2m.Clients.Request.Create(
                scopes: scopes,
                clientId: clientId,
                clientSecret: clientSecret,
                clientName: clientName,
                clientDescription: clientDescription,
                trustedMetadata: trustedMetadata
            )
        )
    }
}
