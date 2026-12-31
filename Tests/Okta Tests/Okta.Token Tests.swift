import Okta
import Testing

@Suite struct `Okta.Token Tests` {}

extension `Okta.Token Tests` {
    @Test
    func `a token made from a text describes itself as that text`() {
        let text: Swift.String = "token"
        let token = Okta.Token(text)

        #expect(token.description == text)
        #expect(token == Okta.Token(rawValue: text))
    }
}
