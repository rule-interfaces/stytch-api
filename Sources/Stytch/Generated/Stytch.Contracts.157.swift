import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Users {
    public struct Totp: Sendable {
        package let contract: StytchContracts.API
        package let totpId: String
    }
}

extension Stytch.Path.Users {
    public func totp(_ totpId: String) -> Stytch.Path.Users.Totp { .init(contract: contract, totpId: totpId) }
}

extension Stytch.Path.Users.Totp {
    public func delete() async throws(Stytch.Failure) -> Stytch.UserDeleteTOTPResponse { try await self.contract.users.totps.delete(totpId: self.totpId) }
}
