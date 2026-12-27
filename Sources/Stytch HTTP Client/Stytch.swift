#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_7617
    public import IETF_RFC_9110
    public import Stytch

    extension Stytch {
        public static func origin(of environment: Stytch.Environment) -> IETF.RFC.`3986`.URI {
            switch environment {
            case .live: IETF.RFC.`3986`.URI(unchecked: "https://api.stytch.com")
            case .test: IETF.RFC.`3986`.URI(unchecked: "https://test.stytch.com")
            }
        }

        public static func client(
            project: Stytch.Project,
            secret: Stytch.Secret,
            at origin: IETF.RFC.`3986`.URI? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let basic: IETF.RFC.`7617`.Basic
            do throws(IETF.RFC.`7617`.Basic.Error) {
                basic = try IETF.RFC.`7617`.Basic(userID: project.description, password: secret.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: "\(error)")
            }
            return try client.origin(origin ?? Stytch.origin(of: Stytch.Environment(of: project))).basic(basic)
        }
    }
#endif
