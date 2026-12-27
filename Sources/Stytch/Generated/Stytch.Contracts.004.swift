public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.ConnectedApps {
    public struct Clients: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.ConnectedApps {
    public var clients: Stytch.Path.ConnectedApps.Clients { .init(contract: contract) }
}

extension Stytch.Path.ConnectedApps.Clients {
    public func create(
        clientType: StytchContracts1.ConnectedApps.Clients.Request.Create.ClientType,
        clientName: String? = nil,
        clientDescription: String? = nil,
        redirectUrls: [String]? = nil,
        fullAccessAllowed: Bool? = nil,
        accessTokenExpiryMinutes: Int32? = nil,
        accessTokenCustomAudience: String? = nil,
        accessTokenTemplateContent: String? = nil,
        postLogoutRedirectUrls: [String]? = nil,
        logoUrl: String? = nil,
        bypassConsentForOfflineAccess: Bool? = nil,
        idTokenTemplateContent: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsCreateResponse {
        try await self.contract.connectedApps.clients.create(
            StytchContracts1.ConnectedApps.Clients.Request.Create(
                clientType: clientType,
                clientName: clientName,
                clientDescription: clientDescription,
                redirectUrls: redirectUrls,
                fullAccessAllowed: fullAccessAllowed,
                accessTokenExpiryMinutes: accessTokenExpiryMinutes,
                accessTokenCustomAudience: accessTokenCustomAudience,
                accessTokenTemplateContent: accessTokenTemplateContent,
                postLogoutRedirectUrls: postLogoutRedirectUrls,
                logoUrl: logoUrl,
                bypassConsentForOfflineAccess: bypassConsentForOfflineAccess,
                idTokenTemplateContent: idTokenTemplateContent
            )
        )
    }
}
