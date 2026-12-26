public import Coder
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin.Oauth {
    public struct Clients: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin.Oauth {
    public var clients: Supabase.Auth.Path.Admin.Oauth.Clients { .init(contract: contract) }
}

extension Supabase.Auth.Path.Admin.Oauth.Clients {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.Oauth.Clients.Reply.List {
        try await self.contract.admin.oauth.clients.list(SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        clientName: String,
        redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        clientType: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.ClientType? = nil,
        tokenEndpointAuthMethod: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.TokenEndpointAuthMethod? = nil,
        grantTypes: [SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create.GrantTypes]? = nil,
        responseTypes: [String]? = nil,
        scope: String? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient {
        try await self.contract.admin.oauth.clients.create(
            SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Create(
                clientName: clientName,
                redirectUris: redirectUris,
                clientUri: clientUri,
                logoUri: logoUri,
                clientType: clientType,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                grantTypes: grantTypes,
                responseTypes: responseTypes,
                scope: scope
            )
        )
    }
}
