public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rbac: Rbac.Interface, Sendable {
        public protocol Interface {
            var policy: StytchContracts2.Rbac.Policy { get }
        }
    }
}

extension StytchContracts2.Rbac: HTTP.Interface {}
