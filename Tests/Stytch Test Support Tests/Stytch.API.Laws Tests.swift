import Byte
import Stytch
import Stytch_Test_Support
import Testing

@Suite struct `Stytch.API.Laws Tests` {}

extension `Stytch.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Stytch.API.Call = .users(.delete(.init(userId: "user-test-1")))
        let api = Stytch.API(sending: { request in
            guard request.target.reference == "/v1/users/user-test-1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(
                status: .ok,
                headers: [],
                content: #"{"request_id":"r","user_id":"user-test-1","status_code":200}"#.utf8.map(Byte.init(bitPattern:))
            )
        })

        #expect(try Stytch.API.router.request(for: call).target.reference == "/v1/users/user-test-1")
        #expect(try Stytch.API.Laws.reads(call))
        _ = try await Stytch.Path(api).user("user-test-1").delete()
    }
}
