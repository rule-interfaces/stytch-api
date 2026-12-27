public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerdictReasons: VerdictReasons.Interface, Sendable {
        public protocol Interface {
            var override: StytchContracts2.VerdictReasons.Override { get }
            var list: StytchContracts2.VerdictReasons.List { get }
        }
    }
}

extension StytchContracts2.VerdictReasons: HTTP.Interface {}
