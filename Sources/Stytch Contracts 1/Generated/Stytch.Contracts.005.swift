public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.ConnectedApps.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            var rotate: StytchContracts1.ConnectedApps.Clients.Secrets.Rotate { get }
        }
    }
}

extension StytchContracts1.ConnectedApps.Clients.Secrets: HTTP.Interface {}
