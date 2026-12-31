public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct User: Sendable {
        package let contract: StytchContracts.API
        package let userId: String
    }
}

extension Stytch.Path {
    public func user(_ userId: String) -> Stytch.Path.User { .init(contract: contract, userId: userId) }
}

extension Stytch.Path.User {
    public func get() async throws(Stytch.Failure) -> Stytch.UserGetResponse { try await self.contract.users.get(userId: self.userId) }

    public func update(
        name: Stytch.Name? = nil,
        attributes: Stytch.Attributes? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        externalId: String? = nil,
        roles: [String]? = nil
    ) async throws(Stytch.Failure) -> Stytch.UserUpdateResponse {
        try await self.contract.users.update(
            userId: self.userId,
            StytchContracts2.Users.Request.Update(name: name, attributes: attributes, trustedMetadata: trustedMetadata, untrustedMetadata: untrustedMetadata, externalId: externalId, roles: roles)
        )
    }

    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteResponse { try await self.contract.users.delete(userId: self.userId) }
}
