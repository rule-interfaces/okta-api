import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Okta
import Okta_Test_Support
import Testing

@Suite struct `Okta.API Tests` {}

extension `Okta.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String) -> Okta.Path {
        Okta.Path(
            Okta.API(sending: { _ in
                var response = HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                response.headers.append(IETF.RFC.`9110`.Field(name: .contentType, value: .init(unchecked: "application/json")))
                return response
            })
        )
    }

    @Test
    func `the group of the description's example is read`() async throws {
        let example = #"""
            {"id":"00g1emaKYZTWRYYRRTSK","created":"2015-02-06T10:11:28.000Z","lastUpdated":"2015-10-05T19:16:43.000Z","lastMembershipUpdated":"2015-11-28T19:15:32.000Z","objectClass":["okta:user_group"],"type":"OKTA_GROUP","profile":{"name":"West Coast users","description":"All users West of The Rockies"}}
            """#
        let group = try await Self.answering(.ok, example).api.v1.groups("00g1emaKYZTWRYYRRTSK").get()

        #expect(group.id == "00g1emaKYZTWRYYRRTSK")
        #expect(group.objectClass == ["okta:user_group"])
        #expect(group.created?.text == "2015-02-06T10:11:28.000Z")
        #expect(group.profile == .oktaUserGroupProfile(.init(description: "All users West of The Rockies", name: "West Coast users")))
    }

    @Test
    func `a group is written as it is read`() throws {
        let example = #"{"id":"00g1","type":"OKTA_GROUP","profile":{"name":"West","description":"Users"}}"#
        let group = try Okta.Group.coder.parse(example)

        #expect(try Okta.Group.coder.parse(json: Okta.Group.coder.json(group)) == group)
    }

    @Test
    func `a refusal gives Okta's error code and words`() async {
        let router = Self.answering(
            .unauthorized,
            #"{"errorCode":"E0000011","errorSummary":"Invalid token provided","errorLink":"E0000011","errorId":"sample","errorCauses":[]}"#
        )

        await #expect(
            throws: Okta.Failure.refused(.unauthorized, code: "E0000011", reason: "Invalid token provided")
        ) {
            _ = try await router.api.v1.groups("00g1").get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Okta.Failure.refused(.badRequest, code: "E0000001", reason: "Api validation failed")
        var response = HTTP.Router.Response(status: .ok)
        try Okta.Failure.Refusal().serialize(failure, into: &response)

        #expect(try Okta.Failure.Refusal().parse(&response) == failure)
    }
}
