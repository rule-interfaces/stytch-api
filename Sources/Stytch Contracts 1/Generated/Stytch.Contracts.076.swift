public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.Oauth.Authenticate { get }
            var discovery: StytchContracts1.B2b.Oauth.Discovery { get }
        }
    }
}

extension StytchContracts1.B2b.Oauth: HTTP.Interface {}
