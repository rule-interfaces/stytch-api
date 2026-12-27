public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var reset: StytchContracts2.Passwords.Email.Reset { get }
        }
    }
}

extension StytchContracts2.Passwords.Email: HTTP.Interface {}
