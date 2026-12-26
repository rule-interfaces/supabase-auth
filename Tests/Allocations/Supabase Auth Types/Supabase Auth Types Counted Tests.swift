#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Supabase
    import Supabase_Auth_Types
    import Testing

    extension Allocations {
        @Test
        func `Failures and the refusal coder`() {
            let refusal = Supabase.Auth.Failure.Refusal()
            let refused = HTTP.Router.Response(status: .unprocessableContent, headers: [], content: nil)
            Self.record("Supabase.Auth.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Supabase.Auth.Failure.unreachable(Supabase.Auth.Failure.unreadable))
            }
            Self.record("Supabase.Auth.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Supabase.Auth.Failure.unreadable(HTTP.Router.Error.mismatch))
            }
            Self.record("Supabase.Auth.Failure.Refusal.parse(_:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try refusal.parse(&response))
                } catch {}
            }
            Self.record("Supabase.Auth.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    try refusal.serialize(.refused(.badRequest, code: nil, reason: nil), into: &response)
                } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
