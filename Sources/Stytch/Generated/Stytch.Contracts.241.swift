import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Webauthn.Authenticate {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Webauthn.Authenticate {
    public var start: Stytch.Path.Webauthn.Authenticate.Start { .init(contract: contract) }
}

extension Stytch.Path.Webauthn.Authenticate.Start {
    public func create(
        domain: String,
        userId: String? = nil,
        returnPasskeyCredentialOptions: Bool? = nil,
        useBase64UrlEncoding: Bool? = nil
    ) async throws(Stytch.Failure) -> Stytch.WebAuthnAuthenticateStartResponse {
        try await self.contract.webauthn.authenticate.start.create(
            StytchContracts2.Webauthn.Authenticate.Start.Request.Create(
                domain: domain,
                userId: userId,
                returnPasskeyCredentialOptions: returnPasskeyCredentialOptions,
                useBase64UrlEncoding: useBase64UrlEncoding
            )
        )
    }
}
