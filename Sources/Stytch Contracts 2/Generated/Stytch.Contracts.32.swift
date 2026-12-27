public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var set: StytchContracts2.Rules.Set { get }
            var list: StytchContracts2.Rules.List { get }
        }
    }
}

extension StytchContracts2.Rules: HTTP.Interface {}
