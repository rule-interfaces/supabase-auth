public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Sso.Saml {
    public struct Metadata: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Sso.Saml {
    public var metadata: Supabase.Auth.Path.Sso.Saml.Metadata { .init(contract: contract) }
}

extension Supabase.Auth.Path.Sso.Saml.Metadata {
    public func get(download: Bool? = nil) async throws(Supabase.Auth.Failure) -> [Byte] {
        try await self.contract.sso.saml.metadata.get(SupabaseAuthContracts.API.Sso.Saml.Metadata.Request.GetQuery(download: download)).body
    }

    public func getReply(download: Bool? = nil) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders, [Byte]> {
        try await self.contract.sso.saml.metadata.get(SupabaseAuthContracts.API.Sso.Saml.Metadata.Request.GetQuery(download: download))
    }
}
