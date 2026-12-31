import Okta
import Testing

@Suite struct `Okta.Access.Token Tests` {}

extension `Okta.Access.Token Tests` {
    @Test
    func `an access token made from a text describes itself as that text`() {
        let text: Swift.String = "token"
        let token = Okta.Access.Token(text)

        #expect(token.description == text)
        #expect(token == Okta.Access.Token(rawValue: text))
    }
}
