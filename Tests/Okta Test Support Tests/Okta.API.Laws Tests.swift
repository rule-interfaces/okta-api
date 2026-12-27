import Okta
import Okta_Test_Support
import Testing

@Suite struct `Okta.API.Laws Tests` {}

extension `Okta.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Okta.API.Call = .api(.v1(.groups(.get(groupId: "00g1"))))
        let api = Okta.API(sending: { request in
            guard request.target.reference == "/api/v1/groups/00g1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"00g1"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Okta.API.router.request(for: call).target.reference == "/api/v1/groups/00g1")
        #expect(try Okta.API.Laws.reads(call))
        #expect(try await Okta.Path(api).api.v1.groups("00g1").get().id == "00g1")
    }
}
