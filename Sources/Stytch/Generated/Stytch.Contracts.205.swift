public import JSON
public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.MagicLinks.Email {
    public struct Invite: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.MagicLinks.Email {
    public var invite: Stytch.Path.MagicLinks.Email.Invite { .init(contract: contract) }
}

extension Stytch.Path.MagicLinks.Email.Invite {
    public func create(
        email: String,
        inviteTemplateId: String? = nil,
        attributes: Stytch.Attributes? = nil,
        name: Stytch.Name? = nil,
        inviteMagicLinkUrl: String? = nil,
        inviteExpirationMinutes: Int32? = nil,
        locale: StytchContracts2.MagicLinks.Email.Invite.Request.Create.Locale? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil
    ) async throws(Stytch.Failure) -> Stytch.MagicLinksEmailInviteResponse {
        try await self.contract.magicLinks.email.invite.create(
            StytchContracts2.MagicLinks.Email.Invite.Request.Create(
                email: email,
                inviteTemplateId: inviteTemplateId,
                attributes: attributes,
                name: name,
                inviteMagicLinkUrl: inviteMagicLinkUrl,
                inviteExpirationMinutes: inviteExpirationMinutes,
                locale: locale,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata
            )
        )
    }
}
