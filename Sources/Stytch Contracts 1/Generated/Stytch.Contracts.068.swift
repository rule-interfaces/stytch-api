public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.MagicLinks.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts1.B2b.MagicLinks.Email.Discovery.Send { get }
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Email.Discovery: HTTP.Interface {}
