public import HTTP
public import HTTP_Router_Reply
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Callback: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var callback: Supabase.Auth.Path.Callback { .init(contract: contract) }
}

extension Supabase.Auth.Path.Callback {
    public func get() async throws(Supabase.Auth.Failure) { _ = try await self.contract.callback.get() }

    public func create() async throws(Supabase.Auth.Failure) { _ = try await self.contract.callback.create() }

    public func getReply() async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Callback.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.callback.get()
    }

    public func createReply() async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Callback.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.callback.create()
    }
}
