import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.User {
    public struct ExternalId: Sendable {
        package let contract: StytchContracts.API
        package let userId: String
    }
}

extension Stytch.Path.User {
    public var externalId: Stytch.Path.User.ExternalId { .init(contract: contract, userId: userId) }
}

extension Stytch.Path.User.ExternalId {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteExternalIdResponse { try await self.contract.users.externalId.delete(userId: self.userId) }
}
