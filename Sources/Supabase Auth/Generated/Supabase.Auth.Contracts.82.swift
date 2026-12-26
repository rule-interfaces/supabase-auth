public import Coder
public import IETF_RFC_3986
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct CustomProviders: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin {
    public var customProviders: Supabase.Auth.Path.Admin.CustomProviders { .init(contract: contract) }
}

extension Supabase.Auth.Path.Admin.CustomProviders {
    public func list(
        type: SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery.TypeValue? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.CustomProviders.Reply.List {
        try await self.contract.admin.customProviders.list(SupabaseAuthContracts.API.Admin.CustomProviders.Request.ListQuery(type: type))
    }

    public func create(
        providerType: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ProviderType,
        identifier: String,
        name: String,
        clientId: String,
        clientSecret: String? = nil,
        clientAuthMethod: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create.ClientAuthMethod? = nil,
        clientAssertionAudience: String? = nil,
        acceptableClientIds: [String]? = nil,
        scopes: [String]? = nil,
        pkceEnabled: Bool? = nil,
        attributeMapping: JSON? = nil,
        customClaimsAllowlist: [String]? = nil,
        authorizationParams: [String: String]? = nil,
        enabled: Bool? = nil,
        emailOptional: Bool? = nil,
        issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        skipNonceCheck: Bool? = nil,
        authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userinfoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.CustomOAuthProvider {
        try await self.contract.admin.customProviders.create(
            SupabaseAuthContracts.API.Admin.CustomProviders.Request.Create(
                providerType: providerType,
                identifier: identifier,
                name: name,
                clientId: clientId,
                clientSecret: clientSecret,
                clientAuthMethod: clientAuthMethod,
                clientAssertionAudience: clientAssertionAudience,
                acceptableClientIds: acceptableClientIds,
                scopes: scopes,
                pkceEnabled: pkceEnabled,
                attributeMapping: attributeMapping,
                customClaimsAllowlist: customClaimsAllowlist,
                authorizationParams: authorizationParams,
                enabled: enabled,
                emailOptional: emailOptional,
                issuer: issuer,
                discoveryUrl: discoveryUrl,
                skipNonceCheck: skipNonceCheck,
                authorizationUrl: authorizationUrl,
                tokenUrl: tokenUrl,
                userinfoUrl: userinfoUrl,
                jwksUri: jwksUri
            )
        )
    }
}
