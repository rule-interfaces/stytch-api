import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.MagicLinks.Email {
    public struct RevokeInvite: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.MagicLinks.Email {
    public var revokeInvite: Stytch.Path.MagicLinks.Email.RevokeInvite { .init(contract: contract) }
}

extension Stytch.Path.MagicLinks.Email.RevokeInvite {
    public func create(email: String) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailRevokeInviteResponse {
        try await self.contract.magicLinks.email.revokeInvite.create(StytchContracts2.MagicLinks.Email.RevokeInvite.Request.Create(email: email))
    }
}
