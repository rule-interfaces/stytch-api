public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Scim.Connection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            var start: StytchContracts1.B2b.Scim.Connection.Rotate.Start { get }
            var complete: StytchContracts1.B2b.Scim.Connection.Rotate.Complete { get }
            var cancel: StytchContracts1.B2b.Scim.Connection.Rotate.Cancel { get }
        }
    }
}

extension StytchContracts1.B2b.Scim.Connection.Rotate: HTTP.Interface {}
