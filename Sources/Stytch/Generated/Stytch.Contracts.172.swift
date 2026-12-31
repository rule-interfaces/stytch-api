import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.CryptoWallets.Authenticate {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.CryptoWallets.Authenticate {
    public var start: Stytch.Path.CryptoWallets.Authenticate.Start { .init(contract: contract) }
}

extension Stytch.Path.CryptoWallets.Authenticate.Start {
    public func create(
        cryptoWalletType: String,
        cryptoWalletAddress: String,
        userId: String? = nil,
        sessionToken: String? = nil,
        sessionJwt: String? = nil,
        siweParams: Stytch.SIWEParams? = nil
    ) async throws(Stytch.Failure) -> Stytch.CryptoWalletAuthenticateStartResponse {
        try await self.contract.cryptoWallets.authenticate.start.create(
            StytchContracts2.CryptoWallets.Authenticate.Start.Request.Create(
                cryptoWalletType: cryptoWalletType,
                cryptoWalletAddress: cryptoWalletAddress,
                userId: userId,
                sessionToken: sessionToken,
                sessionJwt: sessionJwt,
                siweParams: siweParams
            )
        )
    }
}
