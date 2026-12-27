public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Otps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sms: Sms.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts1.B2b.Otps.Sms.Send { get }
            var authenticate: StytchContracts1.B2b.Otps.Sms.Authenticate { get }
        }
    }
}

extension StytchContracts1.B2b.Otps.Sms: HTTP.Interface {}
