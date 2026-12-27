import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Webauthn.Register {
    public struct Start: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Webauthn.Register {
    public var start: Stytch.Path.Webauthn.Register.Start { .init(contract: contract) }
}

extension Stytch.Path.Webauthn.Register.Start {
    public func create(
        userId: String,
        domain: String,
        userAgent: String? = nil,
        authenticatorType: String? = nil,
        returnPasskeyCredentialOptions: Bool? = nil,
        overrideId: String? = nil,
        overrideName: String? = nil,
        overrideDisplayName: String? = nil,
        useBase64UrlEncoding: Bool? = nil
    ) async throws(Stytch.Failure) -> Stytch.WebAuthnRegisterStartResponse {
        try await self.contract.webauthn.register.start.create(
            StytchContracts2.Webauthn.Register.Start.Request.Create(
                userId: userId,
                domain: domain,
                userAgent: userAgent,
                authenticatorType: authenticatorType,
                returnPasskeyCredentialOptions: returnPasskeyCredentialOptions,
                overrideId: overrideId,
                overrideName: overrideName,
                overrideDisplayName: overrideDisplayName,
                useBase64UrlEncoding: useBase64UrlEncoding
            )
        )
    }
}
