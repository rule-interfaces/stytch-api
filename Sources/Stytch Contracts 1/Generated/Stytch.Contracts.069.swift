public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.MagicLinks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var loginOrSignup: StytchContracts1.B2b.MagicLinks.Email.LoginOrSignup { get }
            var invite: StytchContracts1.B2b.MagicLinks.Email.Invite { get }
            var discovery: StytchContracts1.B2b.MagicLinks.Email.Discovery { get }
        }
    }
}

extension StytchContracts1.B2b.MagicLinks.Email: HTTP.Interface {}
