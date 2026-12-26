import Supabase_Auth
import Supabase_Auth_Test_Support
import Testing

@Suite struct `Supabase.Auth.API.Laws Tests` {}

extension `Supabase.Auth.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let id = "14c1560e-2749-4522-bb62-d1458451830a"
        let call: Supabase.Auth.API.Call = .factors(.delete(.init(factorId: .init(text: id))))
        let api = Supabase.Auth.API(sending: { request in
            guard request.target.reference == "/auth/v1/factors/\(id)" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"\#(id)"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Supabase.Auth.API.router.request(for: call).target.reference == "/auth/v1/factors/\(id)")
        #expect(try Supabase.Auth.API.Laws.reads(call))
        #expect(try await Supabase.Auth.Path(api).factor(.init(text: id)).delete().id?.text == id)
    }
}
