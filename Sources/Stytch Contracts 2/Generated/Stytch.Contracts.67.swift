public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            var reset: StytchContracts2.Passwords.Session.Reset { get }
        }
    }
}

extension StytchContracts2.Passwords.Session: HTTP.Interface {}
