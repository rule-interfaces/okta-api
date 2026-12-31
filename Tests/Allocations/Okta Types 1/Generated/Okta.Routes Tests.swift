#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Okta_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Okta.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Okta.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Okta.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Okta.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Okta.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Okta.Indirect.init(_:)", expected: 1) { Benchmark.consume(Okta.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Okta.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Okta.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Okta.Indirect<Swift.Int64>.coder
                let value = Okta.Indirect<Swift.Int64>(1)
                var buffer = Okta.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Okta.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Okta.Joined.Fields.shape", expected: 2) { Benchmark.consume(Okta.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Okta.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Okta.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Okta.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Okta.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Okta.Joined<Swift.Int64> = [1, 2]
                Self.record("Okta.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Okta.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
