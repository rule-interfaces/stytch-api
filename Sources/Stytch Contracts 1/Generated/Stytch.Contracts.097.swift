public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Passwords {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExistingPassword: ExistingPassword.Interface, Sendable {
        public protocol Interface {
            var reset: StytchContracts1.B2b.Passwords.ExistingPassword.Reset { get }
        }
    }
}

extension StytchContracts1.B2b.Passwords.ExistingPassword: HTTP.Interface {}
