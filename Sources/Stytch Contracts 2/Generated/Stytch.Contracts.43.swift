public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Impersonation: Impersonation.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.Impersonation.Authenticate { get }
        }
    }
}

extension StytchContracts2.Impersonation: HTTP.Interface {}
