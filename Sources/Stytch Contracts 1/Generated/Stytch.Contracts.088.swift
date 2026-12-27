import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts1.B2b.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts1.B2b.Passwords.Migrate.Request.Create) async throws(Stytch.Failure) -> Stytch.B2BPasswordMigrateResponse
        }
    }
}

extension StytchContracts1.B2b.Passwords.Migrate: HTTP.Interface {}

extension StytchContracts1.B2b.Passwords.Migrate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/b2b/passwords/migrate"
        HTTP.Body.json(StytchContracts1.B2b.Passwords.Migrate.Request.Create.self)
    }
}

extension StytchContracts1.B2b.Passwords.Migrate {
    public enum Request {}
}

extension StytchContracts1.B2b.Passwords.Migrate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var hash: String
        public var hashType: StytchContracts1.B2b.Passwords.Migrate.Request.Create.HashType
        public var organizationId: String
        @Named("md_5_config")
        public var md5Config: Stytch.MD5Config?
        @Named("argon_2_config")
        public var argon2Config: Stytch.Argon2Config?
        @Named("sha_1_config")
        public var sha1Config: Stytch.SHA1Config?
        @Named("sha_512_config")
        public var sha512Config: Stytch.SHA512Config?
        public var scryptConfig: Stytch.ScryptConfig?
        @Named("pbkdf_2_config")
        public var pbkdf2Config: Stytch.PBKDF2Config?
        public var name: String?
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var roles: [String]?
        public var preserveExistingSessions: Bool?
        public var mfaPhoneNumber: String?
        public var setPhoneNumberVerified: Bool?
        public var externalId: String?

        public init(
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
        ) {
            self.emailAddress = emailAddress
            self.hash = hash
            self.hashType = hashType
            self.organizationId = organizationId
            self.md5Config = md5Config
            self.argon2Config = argon2Config
            self.sha1Config = sha1Config
            self.sha512Config = sha512Config
            self.scryptConfig = scryptConfig
            self.pbkdf2Config = pbkdf2Config
            self.name = name
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.roles = roles
            self.preserveExistingSessions = preserveExistingSessions
            self.mfaPhoneNumber = mfaPhoneNumber
            self.setPhoneNumberVerified = setPhoneNumberVerified
            self.externalId = externalId
        }
    }
}

extension StytchContracts1.B2b.Passwords.Migrate.Request.Create.HashType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bcrypt": .bcrypt
            case "md_5": .md5
            case "argon_2i": .argon2I
            case "argon_2id": .argon2Id
            case "sha_1": .sha1
            case "sha_512": .sha512
            case "scrypt": .scrypt
            case "phpass": .phpass
            case "pbkdf_2": .pbkdf2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcrypt: "bcrypt"
        case .md5: "md_5"
        case .argon2I: "argon_2i"
        case .argon2Id: "argon_2id"
        case .sha1: "sha_1"
        case .sha512: "sha_512"
        case .scrypt: "scrypt"
        case .phpass: "phpass"
        case .pbkdf2: "pbkdf_2"
        case .other(let value): value
        }
    }
}

extension StytchContracts1.B2b.Passwords.Migrate.Request.Create {
    public enum HashType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcrypt
        case md5
        case argon2I
        case argon2Id
        case sha1
        case sha512
        case scrypt
        case phpass
        case pbkdf2
        case other(String)
    }
}
