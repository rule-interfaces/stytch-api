public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Impersonation: Impersonation.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.Impersonation.Authenticate { get }
        }
    }
}

extension StytchContracts1.B2b.Impersonation: HTTP.Interface {}
