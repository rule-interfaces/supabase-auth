public import Coder
public import Domain
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Supabase.Auth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOProvider: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var saml: Supabase.Auth.SSOProvider.Saml?
        public var domains: [Supabase.Auth.SSOProvider.Domains]?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, saml: Supabase.Auth.SSOProvider.Saml? = nil, domains: [Supabase.Auth.SSOProvider.Domains]? = nil) {
            self.id = id
            self.saml = saml
            self.domains = domains
        }
    }
}

extension Supabase.Auth.SSOProvider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var entityId: String?
        public var metadataXml: String?
        public var metadataUrl: String?
        public var attributeMapping: Supabase.Auth.SAMLAttributeMapping?
        public var dedicatedScope: Bool?

        public init(entityId: String? = nil, metadataXml: String? = nil, metadataUrl: String? = nil, attributeMapping: Supabase.Auth.SAMLAttributeMapping? = nil, dedicatedScope: Bool? = nil) {
            self.entityId = entityId
            self.metadataXml = metadataXml
            self.metadataUrl = metadataUrl
            self.attributeMapping = attributeMapping
            self.dedicatedScope = dedicatedScope
        }
    }
}

extension Supabase.Auth.SSOProvider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var domain: Coder::Coder.Text<Domain::Domain>?

        public init(domain: Coder::Coder.Text<Domain::Domain>? = nil) {
            self.domain = domain
        }
    }
}
