public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Discovery {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IntermediateSessions: IntermediateSessions.Interface, Sendable {
        public protocol Interface {
            var exchange: StytchContracts1.B2b.Discovery.IntermediateSessions.Exchange { get }
        }
    }
}

extension StytchContracts1.B2b.Discovery.IntermediateSessions: HTTP.Interface {}
