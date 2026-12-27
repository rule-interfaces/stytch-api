public import JSON
public import Stytch_Contracts_2
public import Stytch_Types

extension Stytch.Path.Passwords {
    public struct Migrate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.Passwords {
    public var migrate: Stytch.Path.Passwords.Migrate { .init(contract: contract) }
}

extension Stytch.Path.Passwords.Migrate {
    public func create(
        email: String,
        hash: String,
        hashType: StytchContracts2.Passwords.Migrate.Request.Create.HashType,
        md5Config: Stytch.MD5Config? = nil,
        argon2Config: Stytch.Argon2Config? = nil,
        sha1Config: Stytch.SHA1Config? = nil,
        sha512Config: Stytch.SHA512Config? = nil,
        scryptConfig: Stytch.ScryptConfig? = nil,
        pbkdf2Config: Stytch.PBKDF2Config? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        setEmailVerified: Bool? = nil,
        name: Stytch.Name? = nil,
        phoneNumber: String? = nil,
        setPhoneNumberVerified: Bool? = nil,
        externalId: String? = nil,
        roles: [String]? = nil
    ) async throws(Stytch.Failure) -> Stytch.PasswordMigrateResponse {
        try await self.contract.passwords.migrate.create(
            StytchContracts2.Passwords.Migrate.Request.Create(
                email: email,
                hash: hash,
                hashType: hashType,
                md5Config: md5Config,
                argon2Config: argon2Config,
                sha1Config: sha1Config,
                sha512Config: sha512Config,
                scryptConfig: scryptConfig,
                pbkdf2Config: pbkdf2Config,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                setEmailVerified: setEmailVerified,
                name: name,
                phoneNumber: phoneNumber,
                setPhoneNumberVerified: setPhoneNumberVerified,
                externalId: externalId,
                roles: roles
            )
        )
    }
}
