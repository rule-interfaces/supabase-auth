public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import Supabase_Auth_Types

extension SupabaseAuthContracts.API.Sso.Saml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acs: Acs.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: SupabaseAuthContracts.API.Sso.Saml.Acs.Request.Create
            ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs: HTTP.Interface {}

extension SupabaseAuthContracts.API.Sso.Saml.Acs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/sso/saml/acs"
        HTTP.Body.form(SupabaseAuthContracts.API.Sso.Saml.Acs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders>, HTTP.Reply.Nothing>, Supabase.Auth.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Supabase.Auth.Failure.refusal)
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs {
    public enum Request {}
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("RelayState")
        public var relayState: String?
        @Named("SAMLArt")
        public var samlArt: String?
        @Named("SAMLResponse")
        public var samlResponse: String?

        public init(relayState: String? = nil, samlArt: String? = nil, samlResponse: String? = nil) {
            self.relayState = relayState
            self.samlArt = samlArt
            self.samlResponse = samlResponse
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.Sso.Saml.Acs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
