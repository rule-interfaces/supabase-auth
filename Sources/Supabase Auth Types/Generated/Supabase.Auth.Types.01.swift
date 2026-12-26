public import JSON
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoTrueSecurity: Hashable, Sendable, JSON.Coded {
        public var captchaToken: String?

        public init(captchaToken: String? = nil) {
            self.captchaToken = captchaToken
        }
    }
}
