public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var intermediateSessions: StytchContracts1.B2b.Discovery.IntermediateSessions { get }
            var organizations: StytchContracts1.B2b.Discovery.Organizations { get }
        }
    }
}

extension StytchContracts1.B2b.Discovery: HTTP.Interface {}
