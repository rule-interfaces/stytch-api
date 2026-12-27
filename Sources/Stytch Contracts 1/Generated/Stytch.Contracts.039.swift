public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts1.B2b {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Idp: Idp.Interface, Sendable {
        public protocol Interface {
            var oauth: StytchContracts1.B2b.Idp.Oauth { get }
        }
    }
}

extension StytchContracts1.B2b.Idp: HTTP.Interface {}
