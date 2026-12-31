public import JSON
public import Stytch_Contracts_1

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
        organizationId: String,
        emailAddress: String,
        inviteRedirectUrl: String? = nil,
        invitedByMemberId: String? = nil,
        name: String? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        inviteTemplateId: String? = nil,
        locale: StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create.Locale? = nil,
        roles: [String]? = nil,
        inviteExpirationMinutes: Int32? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksEmailInviteResponse {
        try await self.contract.b2b.magicLinks.email.invite.create(
            StytchContracts1.B2b.MagicLinks.Email.Invite.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.MagicLinks.Email.Invite.Request.Create(
                organizationId: organizationId,
                emailAddress: emailAddress,
                inviteRedirectUrl: inviteRedirectUrl,
                invitedByMemberId: invitedByMemberId,
                name: name,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                inviteTemplateId: inviteTemplateId,
                locale: locale,
                roles: roles,
                inviteExpirationMinutes: inviteExpirationMinutes
            )
        )
    }
}
