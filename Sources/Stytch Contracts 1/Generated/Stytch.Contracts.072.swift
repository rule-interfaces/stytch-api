public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MagicLinks: MagicLinks.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.MagicLinks.Authenticate { get }
            var email: StytchContracts1.B2b.MagicLinks.Email { get }
            var discovery: StytchContracts1.B2b.MagicLinks.Discovery { get }
        }
    }
}

extension StytchContracts1.B2b.MagicLinks: HTTP.Interface {}
