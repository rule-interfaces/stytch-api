public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct B2b: B2b.Interface, Sendable {
        public protocol Interface {
            var scim: StytchContracts1.B2b.Scim { get }
            var organizations: StytchContracts1.B2b.Organizations { get }
            var idp: StytchContracts1.B2b.Idp { get }
            var sessions: StytchContracts1.B2b.Sessions { get }
            var impersonation: StytchContracts1.B2b.Impersonation { get }
            var rbac: StytchContracts1.B2b.Rbac { get }
            var recoveryCodes: StytchContracts1.B2b.RecoveryCodes { get }
            var totp: StytchContracts1.B2b.Totp { get }
            var discovery: StytchContracts1.B2b.Discovery { get }
            var magicLinks: StytchContracts1.B2b.MagicLinks { get }
            var oauth: StytchContracts1.B2b.Oauth { get }
            var otps: StytchContracts1.B2b.Otps { get }
            var passwords: StytchContracts1.B2b.Passwords { get }
            var sso: StytchContracts1.B2b.Sso { get }
        }
    }
}

extension StytchContracts1.B2b: HTTP.Interface {}
