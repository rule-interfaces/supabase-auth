public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Health: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var health: Supabase.Auth.Path.Health { .init(contract: contract) }
}

extension Supabase.Auth.Path.Health {
    public func get() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Health.Reply.Get { try await self.contract.health.get() }
}
