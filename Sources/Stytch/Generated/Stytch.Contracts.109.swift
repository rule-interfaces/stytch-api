import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords.Email {
    public struct RequireReset: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords.Email {
    public var requireReset: Stytch.Path.B2b.Passwords.Email.RequireReset { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Email.RequireReset {
    public func create(
        emailAddress: String,
        organizationId: String? = nil,
        memberId: String? = nil,
        xStytchMemberSession: String? = nil,
        xStytchMemberSessionJwt: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsEmailRequireResetResponse {
        try await self.contract.b2b.passwords.email.requireReset.create(
            StytchContracts1.B2b.Passwords.Email.RequireReset.Request.CreateHeaders(xStytchMemberSession: xStytchMemberSession, xStytchMemberSessionJwt: xStytchMemberSessionJwt),
            StytchContracts1.B2b.Passwords.Email.RequireReset.Request.Create(emailAddress: emailAddress, organizationId: organizationId, memberId: memberId)
        )
    }
}
