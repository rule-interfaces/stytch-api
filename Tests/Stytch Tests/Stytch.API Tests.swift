import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Stytch
import Testing

@Suite struct `Stytch.API Tests` {}

extension `Stytch.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Stytch.Path {
        Stytch.Path(
            Stytch.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a new user is sent as the description gives it`() throws {
        let example = #"{"email":"sandbox@stytch.com","external_id":"my-external-id"}"#
        let request = try Stytch.API.Users.Request.Create.coder.parse(json: Self.json(example))
        let call = Stytch.API.Call.users(.create(.init(request)))
        let sent = try Stytch.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v1/users")
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
    }

    @Test
    func `the reply to a deleted user is read`() async throws {
        let stytch = Self.answering(.ok, #"{"request_id":"request-id-test-1","user_id":"user-test-1","status_code":200}"#)
        let reply = try await stytch.user("user-test-1").delete()

        #expect(reply.userId == "user-test-1")
        #expect(reply.statusCode == 200)
    }

    @Test(
        arguments: [
            ("unauthorized_credentials", "Unauthorized credentials."),
            ("too_many_requests", "Too many requests have been made."),
        ]
    )
    func `a refusal gives Stytch's type and words`(type: Swift.String, message: Swift.String) async {
        let body =
            #"{"status_code":401,"request_id":"request-id-test-b05c992f-ebdc-489d-a754-c7e70ba13141","error_type":"\#(type)","error_message":"\#(message)","error_url":"https://stytch.com/docs/api/errors/401"}"#
        let stytch = Self.answering(.unauthorized, body)

        await #expect(throws: Stytch.Failure.refused(.unauthorized, code: type, reason: message)) {
            _ = try await stytch.user("user-test-1").delete()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Stytch.Failure.refused(.badRequest, code: "invalid_email", reason: "no email")
        var response = HTTP.Router.Response(status: .ok)
        try Stytch.Failure.refusal.serialize(failure, into: &response)

        #expect(try Stytch.Failure.refusal.parse(&response) == failure)
    }
}
