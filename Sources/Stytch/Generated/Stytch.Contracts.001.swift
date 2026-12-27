public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Stytch_Contracts_1
public import Stytch_Contracts_2

extension StytchContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var connectedApps: StytchContracts1.ConnectedApps { get }
            var b2b: StytchContracts1.B2b { get }
            var users: StytchContracts2.Users { get }
            var sessions: StytchContracts2.Sessions { get }
            var rbac: StytchContracts2.Rbac { get }
            var cryptoWallets: StytchContracts2.CryptoWallets { get }
            var debug: StytchContracts2.Debug { get }
            var fingerprint: StytchContracts2.Fingerprint { get }
            var rules: StytchContracts2.Rules { get }
            var verdictReasons: StytchContracts2.VerdictReasons { get }
            var email: StytchContracts2.Email { get }
            var idp: StytchContracts2.Idp { get }
            var impersonation: StytchContracts2.Impersonation { get }
            var m2m: StytchContracts2.M2m { get }
            var magicLinks: StytchContracts2.MagicLinks { get }
            var passwords: StytchContracts2.Passwords { get }
            var oauth: StytchContracts2.Oauth { get }
            var otps: StytchContracts2.Otps { get }
            var projects: StytchContracts2.Projects { get }
            var totps: StytchContracts2.Totps { get }
            var webauthn: StytchContracts2.Webauthn { get }
        }
    }
}

extension StytchContracts.API: HTTP.Interface {}

extension StytchContracts.API {
    public typealias ConnectedApps = StytchContracts1.ConnectedApps
}

extension StytchContracts.API {
    public typealias B2b = StytchContracts1.B2b
}

extension StytchContracts.API {
    public typealias Users = StytchContracts2.Users
}

extension StytchContracts.API {
    public typealias Sessions = StytchContracts2.Sessions
}

extension StytchContracts.API {
    public typealias Rbac = StytchContracts2.Rbac
}

extension StytchContracts.API {
    public typealias CryptoWallets = StytchContracts2.CryptoWallets
}

extension StytchContracts.API {
    public typealias Debug = StytchContracts2.Debug
}

extension StytchContracts.API {
    public typealias Fingerprint = StytchContracts2.Fingerprint
}

extension StytchContracts.API {
    public typealias Rules = StytchContracts2.Rules
}

extension StytchContracts.API {
    public typealias VerdictReasons = StytchContracts2.VerdictReasons
}

extension StytchContracts.API {
    public typealias Email = StytchContracts2.Email
}

extension StytchContracts.API {
    public typealias Idp = StytchContracts2.Idp
}

extension StytchContracts.API {
    public typealias Impersonation = StytchContracts2.Impersonation
}

extension StytchContracts.API {
    public typealias M2m = StytchContracts2.M2m
}

extension StytchContracts.API {
    public typealias MagicLinks = StytchContracts2.MagicLinks
}

extension StytchContracts.API {
    public typealias Passwords = StytchContracts2.Passwords
}

extension StytchContracts.API {
    public typealias Oauth = StytchContracts2.Oauth
}

extension StytchContracts.API {
    public typealias Otps = StytchContracts2.Otps
}

extension StytchContracts.API {
    public typealias Projects = StytchContracts2.Projects
}

extension StytchContracts.API {
    public typealias Totps = StytchContracts2.Totps
}

extension StytchContracts.API {
    public typealias Webauthn = StytchContracts2.Webauthn
}
