#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts6.Api.V1.Zones.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts6.Api.V1.Zones.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts6.Api.V1.Zones.List.route", expected: 2) { Benchmark.consume(OktaContracts6.Api.V1.Zones.List.route) }
            Self.record("OktaContracts6.Api.V1.Zones.Create.route", expected: 2) { Benchmark.consume(OktaContracts6.Api.V1.Zones.Create.route) }
            Self.record("OktaContracts6.Api.V1.Zones.Get.route", expected: 2) { Benchmark.consume(OktaContracts6.Api.V1.Zones.Get.route) }
            Self.record("OktaContracts6.Api.V1.Zones.Replace.route", expected: 2) { Benchmark.consume(OktaContracts6.Api.V1.Zones.Replace.route) }
            Self.record("OktaContracts6.Api.V1.Zones.Delete.route", expected: 2) { Benchmark.consume(OktaContracts6.Api.V1.Zones.Delete.route) }
        }
    }
#endif
