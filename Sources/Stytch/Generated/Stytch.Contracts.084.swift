public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks.Email {
    public struct Invite: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks.Email {
    public var invite: Stytch.Path.B2b.MagicLinks.Email.Invite { .init(contract: contract) }
}

extension Stytch.Path.B2b.MagicLinks.Email.Invite {
    public func create(
        _ headers: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksEmailInviteResponse {
        try await self.contract.b2b.magicLinks.email.invite.create(headers, request)
    }
}
