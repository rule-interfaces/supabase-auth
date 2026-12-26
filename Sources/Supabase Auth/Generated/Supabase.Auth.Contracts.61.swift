public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Reauthenticate: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var reauthenticate: Supabase.Auth.Path.Reauthenticate { .init(contract: contract) }
}

extension Supabase.Auth.Path.Reauthenticate {
    public func get() async throws(Supabase.Auth.Failure) -> JSON { try await self.contract.reauthenticate.get() }
}
