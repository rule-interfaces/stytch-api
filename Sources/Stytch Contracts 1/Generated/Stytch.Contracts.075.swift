public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discovery: Discovery.Interface, Sendable {
        public protocol Interface {
            var authenticate: StytchContracts1.B2b.Oauth.Discovery.Authenticate { get }
        }
    }
}

extension StytchContracts1.B2b.Oauth.Discovery: HTTP.Interface {}
