enum Values {
    static let email: Coder.Text<Email.Address> = Coder.Text("ada@example.com", read: { (text: Swift.String) throws in try Email.Address(text) })

    static let events: [Coder.Text<IETF.RFC.`3986`.URI>] = [Coder.Text("https://example.com", read: { (text: Swift.String) throws in try IETF.RFC.`3986`.URI(text) })]

    static let admin: Okta.OrgCreationAdmin = Okta.OrgCreationAdmin(
        profile: .init(email: .init("ada@example.com", read: { (_: Swift.String) throws(Swift.CancellationError) in throw Swift.CancellationError() }), login: "ada")
    )
}
