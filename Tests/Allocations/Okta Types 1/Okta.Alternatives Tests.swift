#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import Okta_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Okta.Alternatives.parse(_:) reads a value`() {
            let coding = Okta.Alternatives<JSON>(
                read: { (json: JSON) throws(JSON.Error) in json },
                write: { (json: JSON) throws(JSON.Error) in json }
            )
            let bytes = [Byte](utf8: "true")
            Self.record("Okta.Alternatives.parse(_:)", expected: 0) {
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do { Benchmark.consume(try coding.parse(&events)) } catch {}
            }
        }
    }
#endif
