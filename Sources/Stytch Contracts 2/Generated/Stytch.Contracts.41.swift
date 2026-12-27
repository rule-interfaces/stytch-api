public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Idp: Idp.Interface, Sendable {
        public protocol Interface {
            var oauth: StytchContracts2.Idp.Oauth { get }
        }
    }
}

extension StytchContracts2.Idp: HTTP.Interface {}
