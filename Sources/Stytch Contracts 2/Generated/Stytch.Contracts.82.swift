public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Otps: Otps.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts2.Otps.Authenticate { get }
            var sms: StytchContracts2.Otps.Sms { get }
            var whatsapp: StytchContracts2.Otps.Whatsapp { get }
            var email: StytchContracts2.Otps.Email { get }
        }
    }
}

extension StytchContracts2.Otps: HTTP.Interface {}
