import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.ConnectedApps {
    public struct Client: Sendable {
        package let contract: StytchContracts.API
        package let clientId: String
    }
}

extension Stytch.Path.ConnectedApps {
    public func client(_ clientId: String) -> Stytch.Path.ConnectedApps.Client { .init(contract: contract, clientId: clientId) }
}

extension Stytch.Path.ConnectedApps.Client {
    public func get() async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsGetResponse { try await self.contract.connectedApps.clients.get(clientId: self.clientId) }

    public func update(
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
    ) async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsUpdateResponse {
        try await self.contract.connectedApps.clients.update(
            clientId: self.clientId,
            StytchContracts1.ConnectedApps.Clients.Request.Update(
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

    public func delete() async throws(Stytch.Failure) -> Stytch.ConnectedAppsClientsDeleteResponse { try await self.contract.connectedApps.clients.delete(clientId: self.clientId) }
}
