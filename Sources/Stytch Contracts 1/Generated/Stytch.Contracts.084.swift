public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Otps.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts1.B2b.Otps.Email.Discovery.Send { get }
            var authenticate: StytchContracts1.B2b.Otps.Email.Discovery.Authenticate { get }
        }
    }
}

extension StytchContracts1.B2b.Otps.Email.Discovery: HTTP.Interface {}
