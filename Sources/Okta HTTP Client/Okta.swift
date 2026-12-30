#if HTTPClient
    public import Domain
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Okta

    extension Okta {
        public static func origin(of organization: Domain) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(organization.name)")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Okta.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init("SSWS \(token)")))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Okta.Access.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            return try client.origin(origin).bearer(token: token.description)
        }
    }
#endif
