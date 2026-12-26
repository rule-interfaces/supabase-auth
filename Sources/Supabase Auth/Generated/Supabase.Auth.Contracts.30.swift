public import Coder
public import Domain
import Form_Domain
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Admin.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Admin.Sso.Providers.Reply.List
            func create(_ request: SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create) async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider
            func get(ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider
            func update(
                ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Update
            ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider
            func delete(ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers: HTTP.Interface {}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/sso/providers"
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/admin/sso/providers"
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/admin/sso/providers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "auth/v1/admin/sso/providers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Update.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/v1/admin/sso/providers"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create.TypeValue
        public var metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var metadataXml: String?
        public var domains: [Coder::Coder.Text<Domain::Domain>]?
        public var attributeMapping: Supabase.Auth.SAMLAttributeMapping?
        public var dedicatedScope: Bool?

        public init(
            metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            metadataXml: String? = nil,
            domains: [Coder::Coder.Text<Domain::Domain>]? = nil,
            attributeMapping: Supabase.Auth.SAMLAttributeMapping? = nil,
            dedicatedScope: Bool? = nil
        ) {
            self.metadataUrl = metadataUrl
            self.metadataXml = metadataXml
            self.domains = domains
            self.attributeMapping = attributeMapping
            self.dedicatedScope = dedicatedScope
            self.type = .saml
        }

        private init(
            type: SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create.TypeValue,
            metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            metadataXml: String?,
            domains: [Coder::Coder.Text<Domain::Domain>]?,
            attributeMapping: Supabase.Auth.SAMLAttributeMapping?,
            dedicatedScope: Bool?
        ) {
            self.type = type
            self.metadataUrl = metadataUrl
            self.metadataXml = metadataXml
            self.domains = domains
            self.attributeMapping = attributeMapping
            self.dedicatedScope = dedicatedScope
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var metadataXml: String?
        public var domains: [String]?
        public var attributeMapping: Supabase.Auth.SAMLAttributeMapping?

        public init(metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, metadataXml: String? = nil, domains: [String]? = nil, attributeMapping: Supabase.Auth.SAMLAttributeMapping? = nil) {
            self.metadataUrl = metadataUrl
            self.metadataXml = metadataXml
            self.domains = domains
            self.attributeMapping = attributeMapping
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Supabase.Auth.SSOProvider]?

        public init(items: [Supabase.Auth.SSOProvider]? = nil) {
            self.items = items
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case saml
    }
}
