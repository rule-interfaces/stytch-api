import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Discovery {
    public struct Organizations: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Discovery {
    public var organizations: Stytch.Path.B2b.Discovery.Organizations { .init(contract: contract) }
}

extension Stytch.Path.B2b.Discovery.Organizations {
    public func list(intermediateSessionToken: String? = nil, sessionToken: String? = nil, sessionJwt: String? = nil) async throws(Stytch.Failure) -> Stytch.DiscoveryListResponse {
        try await self.contract.b2b.discovery.organizations.list(
            StytchContracts1.B2b.Discovery.Organizations.Request.List(intermediateSessionToken: intermediateSessionToken, sessionToken: sessionToken, sessionJwt: sessionJwt)
        )
    }
}
