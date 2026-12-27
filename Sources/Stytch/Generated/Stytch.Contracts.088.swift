import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.MagicLinks.Discovery {
    public struct Authenticate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.MagicLinks.Discovery {
    public var authenticate: Stytch.Path.B2b.MagicLinks.Discovery.Authenticate { .init(contract: contract) }
}

extension Stytch.Path.B2b.MagicLinks.Discovery.Authenticate {
    public func create(discoveryMagicLinksToken: String, pkceCodeVerifier: String? = nil) async throws(Stytch.Failure) -> Stytch.B2BMagicLinksDiscoveryAuthenticateResponse {
        try await self.contract.b2b.magicLinks.discovery.authenticate.create(
            StytchContracts1.B2b.MagicLinks.Discovery.Authenticate.Request.Create(discoveryMagicLinksToken: discoveryMagicLinksToken, pkceCodeVerifier: pkceCodeVerifier)
        )
    }
}
