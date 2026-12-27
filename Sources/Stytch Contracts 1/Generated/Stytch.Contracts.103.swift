public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Passwords: Passwords.Interface, Sendable {
        public protocol Interface {
            var strengthCheck: StytchContracts1.B2b.Passwords.StrengthCheck { get }
            var migrate: StytchContracts1.B2b.Passwords.Migrate { get }
            var authenticate: StytchContracts1.B2b.Passwords.Authenticate { get }
            var email: StytchContracts1.B2b.Passwords.Email { get }
            var session: StytchContracts1.B2b.Passwords.Session { get }
            var existingPassword: StytchContracts1.B2b.Passwords.ExistingPassword { get }
            var discovery: StytchContracts1.B2b.Passwords.Discovery { get }
        }
    }
}

extension StytchContracts1.B2b.Passwords: HTTP.Interface {}
