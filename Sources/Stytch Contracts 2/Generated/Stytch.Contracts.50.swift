public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct M2m: M2m.Interface, Sendable {
        public protocol Interface {
            var clients: StytchContracts2.M2m.Clients { get }
        }
    }
}

extension StytchContracts2.M2m: HTTP.Interface {}
