#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Domain
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Okta
    import Okta_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin of an organization`() throws {
            let organization = try Domain("example.okta.com")
            Self.record("Okta.origin(of:)", expected: 3) {
                do { Benchmark.consume(try Okta.origin(of: organization)) } catch {}
            }
        }

        @Test
        func `Client with the API token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(200), headers: [], content: [])
            }
            let token: Okta.Token = "token"
            do throws(any Swift.Error) {
                let origin = try Okta.origin(of: Domain("example.okta.com"))
                Self.record("Okta.client(at: IETF.RFC.`3986`.URI, token: Okta.Token, over: HTTP.Client)", expected: 11) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Okta.client(at: origin, token: token, over: network))
                    } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }

        @Test
        func `Client with an access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .init(200), headers: [], content: [])
            }
            let token: Okta.Access.Token = "token"
            do throws(any Swift.Error) {
                let origin = try Okta.origin(of: Domain("example.okta.com"))
                Self.record("Okta.client(at: IETF.RFC.`3986`.URI, token: Okta.Access.Token, over: HTTP.Client)", expected: 11) {
                    do throws(IETF.RFC.`9110`.Field.Error) {
                        Benchmark.consume(try Okta.client(at: origin, token: token, over: network))
                    } catch {}
                }
            } catch {
                Issue.record(error)
            }
        }
    }
#endif
