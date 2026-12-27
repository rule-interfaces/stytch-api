public import JSON
import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.CryptoWallets {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.CryptoWallets {
    public var authenticate: Stytch.Path.CryptoWallets.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.CryptoWallets.Authenticate {
    public func create(
        cryptoWalletType: String,
        cryptoWalletAddress: String,
        signature: String,
        sessionToken: String? = nil,
        sessionDurationMinutes: Int32? = nil,
        sessionJwt: String? = nil,
        sessionCustomClaims: JSON? = nil,
        telemetryId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.CryptoWalletAuthenticateResponse {
        try await self.contract.cryptoWallets.authenticate.create(
            StytchContracts2.CryptoWallets.Authenticate.Request.Create(
                cryptoWalletType: cryptoWalletType,
                cryptoWalletAddress: cryptoWalletAddress,
                signature: signature,
                sessionToken: sessionToken,
                sessionDurationMinutes: sessionDurationMinutes,
                sessionJwt: sessionJwt,
                sessionCustomClaims: sessionCustomClaims,
                telemetryId: telemetryId
            )
        )
    }
}
