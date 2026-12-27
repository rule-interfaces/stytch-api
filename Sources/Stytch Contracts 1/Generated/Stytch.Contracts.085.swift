public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Otps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var loginOrSignup: StytchContracts1.B2b.Otps.Email.LoginOrSignup { get }
            var authenticate: StytchContracts1.B2b.Otps.Email.Authenticate { get }
            var discovery: StytchContracts1.B2b.Otps.Email.Discovery { get }
        }
    }
}

extension StytchContracts1.B2b.Otps.Email: HTTP.Interface {}
