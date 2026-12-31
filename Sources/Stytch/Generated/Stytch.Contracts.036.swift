public import JSON
public import Stytch_Contracts_1

extension Stytch.Path.B2b.Organizations.Item {
    public struct MemberStep: Sendable {
        package let contract: StytchContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Stytch.Path.B2b.Organizations.Item {
    public func member(_ memberId: String) -> Stytch.Path.B2b.Organizations.Item.MemberStep { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Stytch.Path.B2b.Organizations.Item.MemberStep {
    public func update(
        name: String? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        isBreakglass: Bool? = nil,
        mfaPhoneNumber: String? = nil,
        mfaEnrolled: Bool? = nil,
        roles: [String]? = nil,
        preserveExistingSessions: Bool? = nil,
        defaultMfaMethod: String? = nil,
        emailAddress: String? = nil,
        externalId: String? = nil,
        unlinkEmail: Bool? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersUpdateResponse {
        try await self.contract.b2b.organizations.members.update(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.Request.UpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Organizations.Members.Request.Update(
                name: name,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                isBreakglass: isBreakglass,
                mfaPhoneNumber: mfaPhoneNumber,
                mfaEnrolled: mfaEnrolled,
                roles: roles,
                preserveExistingSessions: preserveExistingSessions,
                defaultMfaMethod: defaultMfaMethod,
                emailAddress: emailAddress,
                externalId: externalId,
                unlinkEmail: unlinkEmail
            )
        )
    }

    public func delete(xStytchMemberSession: String? = nil, xStytchMemberSessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersDeleteResponse {
        try await self.contract.b2b.organizations.members.delete(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.Request.DeleteHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt)
        )
    }

    public func unlinkRetiredEmail(
        emailId: String? = nil,
        emailAddress: String? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersUnlinkRetiredEmailResponse {
        try await self.contract.b2b.organizations.members.unlinkRetiredEmail(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmailHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Organizations.Members.Request.UnlinkRetiredEmail(emailId: emailId, emailAddress: emailAddress)
        )
    }

    public func startEmailUpdate(
        emailAddress: String,
        loginRedirectUrl: String? = nil,
        locale: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.Locale? = nil,
        loginTemplateId: String? = nil,
        deliveryMethod: StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate.DeliveryMethod? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.OrganizationsMembersStartEmailUpdateResponse {
        try await self.contract.b2b.organizations.members.startEmailUpdate(
            organizationId: self.organizationId,
            memberId: self.memberId,
            StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Organizations.Members.Request.StartEmailUpdate(
                emailAddress: emailAddress,
                loginRedirectUrl: loginRedirectUrl,
                locale: locale,
                loginTemplateId: loginTemplateId,
                deliveryMethod: deliveryMethod
            )
        )
    }
}
