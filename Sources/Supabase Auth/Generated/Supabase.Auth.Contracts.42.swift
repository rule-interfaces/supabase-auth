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
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Health.Reply.Get
        }
    }
}

extension SupabaseAuthContracts.API.Health: HTTP.Interface {}

extension SupabaseAuthContracts.API.Health.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/health"
    }
}

extension SupabaseAuthContracts.API.Health {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Health.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var version: String?
        public var name: String?
        public var description: String?

        public init(version: String? = nil, name: String? = nil, description: String? = nil) {
            self.version = version
            self.name = name
            self.description = description
        }
    }
}
