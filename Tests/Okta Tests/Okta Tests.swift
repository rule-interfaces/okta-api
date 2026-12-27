#if HTTPClient
    import Byte
    import Domain
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Okta
    import Okta_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Okta Tests` {}

    extension `Okta Tests` {
        @Test
        func `the client sends a whole request to the organization, with the API token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                let reply = #"{"id":"00g1","type":"OKTA_GROUP","profile":{"name":"West","description":"Users"}}"#
                return HTTP.Router.Response(status: .ok, headers: [], content: reply.utf8.map(Byte.init(bitPattern:)))
            }
            let token: Okta.Token = "token"
            let client = try Okta.client(at: Okta.origin(of: Domain("example.okta.com")), token: token, over: network)
            _ = try await Okta.Path(Okta.API(over: client)).api.v1.groups.create(profile: .init(description: "Users", name: "West"))
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://example.okta.com/api/v1/groups")
            #expect(request.headers[.authorization].map(\.text) == ["SSWS token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"profile":{"description":"Users","name":"West"}}"#
            )
        }

        @Test
        func `an access token is sent as a bearer token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"00g1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let token: Okta.Access.Token = "token"
            let client = try Okta.client(at: Okta.origin(of: Domain("example.okta.com")), token: token, over: network)
            _ = try await Okta.Path(Okta.API(over: client)).api.v1.groups("00g1").get()

            #expect(asked.withLock { $0.first }?.headers[.authorization].map(\.text) == ["Bearer token"])
        }
    }
#endif
