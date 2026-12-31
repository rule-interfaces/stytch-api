import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Totp {
    public struct Migrate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Totp {
    public var migrate: Stytch.Path.B2b.Totp.Migrate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Totp.Migrate {
    public func create(organizationId: String, memberId: String, secret: String, recoveryCodes: [String]) async throws(Stytch.Failure) -> Stytch.B2BTOTPMigrateResponse {
        try await self.contract.b2b.totp.migrate.create(
            StytchContracts1.B2b.Totp.Migrate.Request.Create(organizationId: organizationId, memberId: memberId, secret: secret, recoveryCodes: recoveryCodes)
        )
    }
}
