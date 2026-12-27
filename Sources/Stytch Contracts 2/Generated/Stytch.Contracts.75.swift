public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Otps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sms: Sms.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts2.Otps.Sms.Send { get }
            var loginOrCreate: StytchContracts2.Otps.Sms.LoginOrCreate { get }
        }
    }
}

extension StytchContracts2.Otps.Sms: HTTP.Interface {}
