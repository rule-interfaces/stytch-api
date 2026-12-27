public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Otps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whatsapp: Whatsapp.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts2.Otps.Whatsapp.Send { get }
            var loginOrCreate: StytchContracts2.Otps.Whatsapp.LoginOrCreate { get }
        }
    }
}

extension StytchContracts2.Otps.Whatsapp: HTTP.Interface {}
