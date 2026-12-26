public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Sso.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: SupabaseAuthContracts.API.Sso.Saml.Metadata.Request.GetQuery
            ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders, [Byte]>
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata: HTTP.Interface {}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/sso/saml/metadata"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/xml"))
        HTTP.Query.form(SupabaseAuthContracts.API.Sso.Saml.Metadata.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders>, HTTP.Reply.Octets>, Supabase.Auth.Failure.Refusal>
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "xml")),
            or: Supabase.Auth.Failure.refusal
        )
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var download: Bool?

        public init(download: Bool? = nil) {
            self.download = download
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentDisposition: String?
        public var cacheControl: String?

        public init(contentDisposition: String? = nil, cacheControl: String? = nil) {
            self.contentDisposition = contentDisposition
            self.cacheControl = cacheControl
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders {
    public static var names: [String] { ["Content-Disposition", "Cache-Control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentDisposition: values.contentDisposition, cacheControl: values.cacheControl)
    }

    public var values: Values { .init(contentDisposition: contentDisposition, cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.Sso.Saml.Metadata.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Disposition")
        public var contentDisposition: String?
        @Named("Cache-Control")
        public var cacheControl: String?

        public init(contentDisposition: String? = nil, cacheControl: String? = nil) {
            self.contentDisposition = contentDisposition
            self.cacheControl = cacheControl
        }
    }
}
