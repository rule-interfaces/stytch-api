public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b.Idp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var authorize: StytchContracts1.B2b.Idp.Oauth.Authorize { get }
        }
    }
}

extension StytchContracts1.B2b.Idp.Oauth: HTTP.Interface {}
