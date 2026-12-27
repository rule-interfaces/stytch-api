public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Stytch_Types

extension StytchContracts1.B2b.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String) async throws(Stytch.Failure) -> Stytch.OrganizationMetricsResponse
        }
    }
}

extension StytchContracts1.B2b.Organizations.Metrics: HTTP.Interface {}

extension StytchContracts1.B2b.Organizations.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/b2b/organizations"
        \.organizationId
        "metrics"
    }
}
