import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Stytch_Types

extension StytchContracts2.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: StytchContracts2.Passwords.Migrate.Request.Create) async throws(Stytch.Failure) -> Stytch.PasswordMigrateResponse
        }
    }
}

extension StytchContracts2.Passwords.Migrate: HTTP.Interface {}

extension StytchContracts2.Passwords.Migrate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/passwords/migrate"
        HTTP.Body.json(StytchContracts2.Passwords.Migrate.Request.Create.self)
    }
}

extension StytchContracts2.Passwords.Migrate {
    public enum Request {}
}

extension StytchContracts2.Passwords.Migrate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var hash: String
        public var hashType: StytchContracts2.Passwords.Migrate.Request.Create.HashType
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
        public var trustedMetadata: JSON?
        public var untrustedMetadata: JSON?
        public var setEmailVerified: Bool?
        public var name: Stytch.Name?
        public var phoneNumber: String?
        public var setPhoneNumberVerified: Bool?
        public var externalId: String?
        public var roles: [String]?

        public init(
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
        ) {
            self.email = email
            self.hash = hash
            self.hashType = hashType
            self.md5Config = md5Config
            self.argon2Config = argon2Config
            self.sha1Config = sha1Config
            self.sha512Config = sha512Config
            self.scryptConfig = scryptConfig
            self.pbkdf2Config = pbkdf2Config
            self.trustedMetadata = trustedMetadata
            self.untrustedMetadata = untrustedMetadata
            self.setEmailVerified = setEmailVerified
            self.name = name
            self.phoneNumber = phoneNumber
            self.setPhoneNumberVerified = setPhoneNumberVerified
            self.externalId = externalId
            self.roles = roles
        }
    }
}

extension StytchContracts2.Passwords.Migrate.Request.Create.HashType {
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

extension StytchContracts2.Passwords.Migrate.Request.Create {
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
