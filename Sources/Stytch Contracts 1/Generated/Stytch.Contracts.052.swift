public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rbac: Rbac.Interface, Sendable {
        public protocol Interface {
            var policy: StytchContracts1.B2b.Rbac.Policy { get }
            var organizations: StytchContracts1.B2b.Rbac.Organizations { get }
        }
    }
}

extension StytchContracts1.B2b.Rbac: HTTP.Interface {}
