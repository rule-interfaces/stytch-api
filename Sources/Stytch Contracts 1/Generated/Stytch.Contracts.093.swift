public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var reset: StytchContracts1.B2b.Passwords.Email.Reset { get }
            var requireReset: StytchContracts1.B2b.Passwords.Email.RequireReset { get }
        }
    }
}

extension StytchContracts1.B2b.Passwords.Email: HTTP.Interface {}
