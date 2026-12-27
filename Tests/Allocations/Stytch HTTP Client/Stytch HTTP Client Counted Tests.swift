#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Stytch
    import Stytch_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin and client`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let project: Stytch.Project = "project-test-1"
            let secret: Stytch.Secret = "secret"
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://test.stytch.com")
            Self.record("Stytch.origin(of:)", expected: 1) { Benchmark.consume(Stytch.origin(of: .test)) }
            // CEILING: the Basic credentials, their Base64 text, their field and the two steps of the client that it is added to.
            Self.record("Stytch.client(project:secret:at:over:)", expected: 17) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Stytch.client(project: project, secret: secret, at: origin, over: network))
                } catch {}
            }
        }
    }
#endif
