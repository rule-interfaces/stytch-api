public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2.Idp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var authorize: StytchContracts2.Idp.Oauth.Authorize { get }
        }
    }
}

extension StytchContracts2.Idp.Oauth: HTTP.Interface {}
