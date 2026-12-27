public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var attach: StytchContracts2.Oauth.Attach { get }
            var authenticate: StytchContracts2.Oauth.Authenticate { get }
        }
    }
}

extension StytchContracts2.Oauth: HTTP.Interface {}
