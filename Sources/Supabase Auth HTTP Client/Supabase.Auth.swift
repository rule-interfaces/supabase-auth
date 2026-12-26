#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Supabase_Auth

    extension Supabase.Auth {
        public static func origin(of project: Supabase.Auth.Project) throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
            try IETF.RFC.`3986`.URI("https://\(project).supabase.co")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Supabase.Auth.Key,
            token: Supabase.Auth.Token? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let keyed =
                client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Supabase.Auth.Key.field, value: try .init(key.description)))
            guard let token else { return keyed }
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try keyed.bearer(bearer)
        }
    }
#endif
