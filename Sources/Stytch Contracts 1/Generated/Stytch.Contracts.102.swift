public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.Passwords.Discovery.Authenticate { get }
            var email: StytchContracts1.B2b.Passwords.Discovery.Email { get }
        }
    }
}

extension StytchContracts1.B2b.Passwords.Discovery: HTTP.Interface {}
