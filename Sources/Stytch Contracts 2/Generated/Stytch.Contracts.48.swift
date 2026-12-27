public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.M2m.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rotate: StytchContracts2.M2m.Clients.Secrets.Rotate { get }
        }
    }
}

extension StytchContracts2.M2m.Clients.Secrets: HTTP.Interface {}
