import Coder_Macros
public import JSON
public import JSON_Macros
public import Supabase

extension Supabase.Auth.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("error_code")
        public var name: String?
        public var msg: String?
        public var error: String?
        public var errorDescription: String?

        public init(name: String? = nil, msg: String? = nil, error: String? = nil, errorDescription: String? = nil) {
            self.name = name
            self.msg = msg
            self.error = error
            self.errorDescription = errorDescription
        }
    }
}

extension Supabase.Auth.Failure.Explanation {
    public var code: String? { name ?? error }

    public var reason: String? { msg ?? errorDescription }
}
