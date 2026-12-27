public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedApps: ConnectedApps.Interface, Sendable {
        public protocol Interface {
            var clients: StytchContracts1.ConnectedApps.Clients { get }
        }
    }
}

extension StytchContracts1.ConnectedApps: HTTP.Interface {}
