public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.MagicLinks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.MagicLinks.Discovery.Authenticate { get }
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Discovery: HTTP.Interface {}
