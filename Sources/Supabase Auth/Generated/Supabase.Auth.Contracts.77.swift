public import Coder
public import Domain
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin.Sso {
    public struct Providers: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin.Sso {
    public var providers: Supabase.Auth.Path.Admin.Sso.Providers { .init(contract: contract) }
}

extension Supabase.Auth.Path.Admin.Sso.Providers {
    public func list() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.Sso.Providers.Reply.List { try await self.contract.admin.sso.providers.list() }

    public func create(
        metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        metadataXml: String? = nil,
        domains: [Coder::Coder.Text<Domain::Domain>]? = nil,
        attributeMapping: Supabase.Auth.SAMLAttributeMapping? = nil,
        dedicatedScope: Bool? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider {
        try await self.contract.admin.sso.providers.create(
            SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create(
                metadataUrl: metadataUrl,
                metadataXml: metadataXml,
                domains: domains,
                attributeMapping: attributeMapping,
                dedicatedScope: dedicatedScope
            )
        )
    }
}
