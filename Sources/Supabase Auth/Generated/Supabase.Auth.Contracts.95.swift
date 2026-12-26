public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Settings: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var settings: Supabase.Auth.Path.Settings { .init(contract: contract) }
}

extension Supabase.Auth.Path.Settings {
    public func get() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Settings.Reply.Get { try await self.contract.settings.get() }
}
