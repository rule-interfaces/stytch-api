public import Stytch_Contracts_1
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
        _ headers: StytchContracts1.B2b.Passwords.Email.RequireReset.Request.CreateHeaders,
        _ request: StytchContracts1.B2b.Passwords.Email.RequireReset.Request.Create
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordsEmailRequireResetResponse {
        try await self.contract.b2b.passwords.email.requireReset.create(headers, request)
    }
}
