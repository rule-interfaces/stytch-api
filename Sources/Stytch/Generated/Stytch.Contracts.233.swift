import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct Totps: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var totps: Stytch.Path.Totps { .init(contract: contract) }
}

extension Stytch.Path.Totps {
    public func create(userId: String, expirationMinutes: Int32? = nil) async throws(Stytch.Failure) -> Stytch.TOTPCreateResponse {
        try await self.contract.totps.create(StytchContracts2.Totps.Request.Create(userId: userId, expirationMinutes: expirationMinutes))
    }
}
