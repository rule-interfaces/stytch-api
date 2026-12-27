public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Otps: Otps.Interface, Sendable {
        public protocol Interface {
            var sms: StytchContracts1.B2b.Otps.Sms { get }
            var email: StytchContracts1.B2b.Otps.Email { get }
        }
    }
}

extension StytchContracts1.B2b.Otps: HTTP.Interface {}
