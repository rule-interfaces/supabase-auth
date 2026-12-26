public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Settings.Reply.Get
        }
    }
}

extension SupabaseAuthContracts.API.Settings: HTTP.Interface {}

extension SupabaseAuthContracts.API.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/settings"
    }
}

extension SupabaseAuthContracts.API.Settings {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var disableSignup: Bool?
        public var mailerAutoconfirm: Bool?
        public var phoneAutoconfirm: Bool?
        public var smsProvider: String?
        public var samlEnabled: Bool?
        public var external: [String: Bool]?

        public init(disableSignup: Bool? = nil, mailerAutoconfirm: Bool? = nil, phoneAutoconfirm: Bool? = nil, smsProvider: String? = nil, samlEnabled: Bool? = nil, external: [String: Bool]? = nil) {
            self.disableSignup = disableSignup
            self.mailerAutoconfirm = mailerAutoconfirm
            self.phoneAutoconfirm = phoneAutoconfirm
            self.smsProvider = smsProvider
            self.samlEnabled = samlEnabled
            self.external = external
        }
    }
}
