public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExistingPassword: ExistingPassword.Interface, Sendable {
        public protocol Interface {
            var reset: StytchContracts2.Passwords.ExistingPassword.Reset { get }
        }
    }
}

extension StytchContracts2.Passwords.ExistingPassword: HTTP.Interface {}
