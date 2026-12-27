public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Debug: Debug.Interface, Sendable {
        public protocol Interface {
            var whoami: StytchContracts2.Debug.Whoami { get }
        }
    }
}

extension StytchContracts2.Debug: HTTP.Interface {}
