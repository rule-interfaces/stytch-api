import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path {
    public struct MagicLinks: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path {
    public var magicLinks: Stytch.Path.MagicLinks { .init(contract: contract) }
}

extension Stytch.Path.MagicLinks {
    public func create(userId: String, expirationMinutes: Int32? = nil, attributes: Stytch.Attributes? = nil) async throws(Stytch.Failure) -> Stytch.MagicCreateResponse {
        try await self.contract.magicLinks.create(StytchContracts2.MagicLinks.Request.Create(userId: userId, expirationMinutes: expirationMinutes, attributes: attributes))
    }
}
