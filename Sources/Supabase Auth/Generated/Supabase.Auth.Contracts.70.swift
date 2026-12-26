public import HTTP
public import HTTP_Router_Reply
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Sso.Saml {
    public struct Acs: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Sso.Saml {
    public var acs: Supabase.Auth.Path.Sso.Saml.Acs { .init(contract: contract) }
}

extension Supabase.Auth.Path.Sso.Saml.Acs {
    public func create(relayState: String? = nil, sAMLArt: String? = nil, sAMLResponse: String? = nil) async throws(Supabase.Auth.Failure) {
        _ = try await self.contract.sso.saml.acs.create(SupabaseAuthContracts.API.Sso.Saml.Acs.Request.Create(relayState: relayState, sAMLArt: sAMLArt, sAMLResponse: sAMLResponse))
    }

    public func createReply(
        relayState: String? = nil,
        sAMLArt: String? = nil,
        sAMLResponse: String? = nil
    ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.sso.saml.acs.create(SupabaseAuthContracts.API.Sso.Saml.Acs.Request.Create(relayState: relayState, sAMLArt: sAMLArt, sAMLResponse: sAMLResponse))
    }
}
