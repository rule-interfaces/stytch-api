public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Otps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var send: StytchContracts2.Otps.Email.Send { get }
            var loginOrCreate: StytchContracts2.Otps.Email.LoginOrCreate { get }
        }
    }
}

extension StytchContracts2.Otps.Email: HTTP.Interface {}
