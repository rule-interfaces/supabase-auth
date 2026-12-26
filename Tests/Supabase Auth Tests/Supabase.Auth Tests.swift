#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Supabase_Auth
    import Supabase_Auth_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Supabase.Auth Tests` {}

    extension `Supabase.Auth Tests` {
        private static func sent(token: Supabase.Auth.Token?) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"14c1560e-2749-4522-bb62-d1458451830a"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Supabase.Auth.client(at: Supabase.Auth.origin(of: "abcdefghijklmnopqrst"), key: "key", token: token, over: network)
            _ = try await Supabase.Auth.Path(Supabase.Auth.API(over: client)).user.update(data: ["name": "Ada"])
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the project, with the key and the token`() async throws {
            let request = try await Self.sent(token: "token")

            #expect(request.method == .put)
            #expect(request.target.reference == "https://abcdefghijklmnopqrst.supabase.co/auth/v1/user")
            #expect(request.headers[Supabase.Auth.Key.field].map(\.text) == ["key"])
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"data":{"name":"Ada"}}"#)
        }

        @Test
        func `without a token only the key is sent`() async throws {
            let request = try await Self.sent(token: nil)

            #expect(request.headers[Supabase.Auth.Key.field].map(\.text) == ["key"])
            #expect(request.headers[.authorization].isEmpty)
        }
    }
#endif
