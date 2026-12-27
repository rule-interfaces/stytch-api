#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Stytch
    import Stytch_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Stytch Tests` {}

    extension `Stytch Tests` {
        @Test
        func `the client sends a whole request with the project and its secret`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(
                    status: .ok,
                    headers: [],
                    content: #"{"request_id":"request-id-test-1","user_id":"user-test-1","status_code":200}"#.utf8.map(Byte.init(bitPattern:))
                )
            }
            let client = try Stytch.client(project: "project-test-1", secret: "s3cret", over: network)
            let reply = try await Stytch.Path(Stytch.API(over: client)).user("user-test-1").delete()

            #expect(reply.userId == "user-test-1")
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .delete)
            #expect(request.target.reference == "https://test.stytch.com/v1/users/user-test-1")
            #expect(request.headers[.authorization].map(\.text) == ["Basic cHJvamVjdC10ZXN0LTE6czNjcmV0"])
            #expect((request.content ?? []).isEmpty)
        }

        @Test(arguments: [
            ("project-live-1", "https://api.stytch.com"),
            ("project-test-1", "https://test.stytch.com"),
        ])
        func `the project chooses its origin`(project: Swift.String, origin: Swift.String) {
            #expect(Stytch.origin(of: Stytch.Environment(of: Stytch.Project(project))).description == origin)
        }
    }
#endif
