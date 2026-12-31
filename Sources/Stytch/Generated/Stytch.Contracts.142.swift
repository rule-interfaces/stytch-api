public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct Users: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var users: Stytch.Path.Users { .init(contract: contract) }
}

extension Stytch.Path.Users {
    public func create(
        email: String? = nil,
        name: Stytch.Name? = nil,
        attributes: Stytch.Attributes? = nil,
        phoneNumber: String? = nil,
        createUserAsPending: Bool? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        externalId: String? = nil,
        roles: [String]? = nil
    ) async throws(Stytch.Failure) -> Stytch.UserCreateResponse {
        try await self.contract.users.create(
            StytchContracts2.Users.Request.Create(
                email: email,
                name: name,
                attributes: attributes,
                phoneNumber: phoneNumber,
                createUserAsPending: createUserAsPending,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                externalId: externalId,
                roles: roles
            )
        )
    }
}
