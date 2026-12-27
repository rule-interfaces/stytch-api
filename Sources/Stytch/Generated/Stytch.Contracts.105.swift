public import JSON
public import Stytch_Contracts_1
public import Stytch_Types

extension Stytch.Path.B2b.Passwords {
    public struct Migrate: Sendable {
        package let contract: StytchContracts.API
    }
}

extension Stytch.Path.B2b.Passwords {
    public var migrate: Stytch.Path.B2b.Passwords.Migrate { .init(contract: contract) }
}

extension Stytch.Path.B2b.Passwords.Migrate {
    public func create(
        emailAddress: String,
        hash: String,
        hashType: StytchContracts1.B2b.Passwords.Migrate.Request.Create.HashType,
        organizationId: String,
        md5Config: Stytch.MD5Config? = nil,
        argon2Config: Stytch.Argon2Config? = nil,
        sha1Config: Stytch.SHA1Config? = nil,
        sha512Config: Stytch.SHA512Config? = nil,
        scryptConfig: Stytch.ScryptConfig? = nil,
        pbkdf2Config: Stytch.PBKDF2Config? = nil,
        name: String? = nil,
        trustedMetadata: JSON? = nil,
        untrustedMetadata: JSON? = nil,
        roles: [String]? = nil,
        preserveExistingSessions: Bool? = nil,
        mfaPhoneNumber: String? = nil,
        setPhoneNumberVerified: Bool? = nil,
        externalId: String? = nil
    ) async throws(Stytch.Failure) -> Stytch.B2BPasswordMigrateResponse {
        try await self.contract.b2b.passwords.migrate.create(
            StytchContracts1.B2b.Passwords.Migrate.Request.Create(
                emailAddress: emailAddress,
                hash: hash,
                hashType: hashType,
                organizationId: organizationId,
                md5Config: md5Config,
                argon2Config: argon2Config,
                sha1Config: sha1Config,
                sha512Config: sha512Config,
                scryptConfig: scryptConfig,
                pbkdf2Config: pbkdf2Config,
                name: name,
                trustedMetadata: trustedMetadata,
                untrustedMetadata: untrustedMetadata,
                roles: roles,
                preserveExistingSessions: preserveExistingSessions,
                mfaPhoneNumber: mfaPhoneNumber,
                setPhoneNumberVerified: setPhoneNumberVerified,
                externalId: externalId
            )
        )
    }
}
