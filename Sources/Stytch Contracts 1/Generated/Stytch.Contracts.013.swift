public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var connection: StytchContracts1.B2b.Scim.Connection { get }
        }
    }
}

extension StytchContracts1.B2b.Scim: HTTP.Interface {}
