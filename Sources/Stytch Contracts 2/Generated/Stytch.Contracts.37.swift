public import HTTP
public import HTTP_Router_Interface
public import Interface

extension StytchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var risk: StytchContracts2.Email.Risk { get }
        }
    }
}

extension StytchContracts2.Email: HTTP.Interface {}
