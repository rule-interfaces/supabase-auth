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

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Callback: Callback.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Callback.Reply.GetHeaders, HTTP.Reply.Nothing>
            func create() async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Callback.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension SupabaseAuthContracts.API.Callback: HTTP.Interface {}

extension SupabaseAuthContracts.API.Callback.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/v1/callback"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.Callback.Reply.GetHeaders>, HTTP.Reply.Nothing>, Supabase.Auth.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.Callback.Reply.GetHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Supabase.Auth.Failure.refusal)
    }
}

extension SupabaseAuthContracts.API.Callback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/v1/callback"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, SupabaseAuthContracts.API.Callback.Reply.CreateHeaders>, HTTP.Reply.Nothing>, Supabase.Auth.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(SupabaseAuthContracts.API.Callback.Reply.CreateHeaders.self), HTTP.Reply.Nothing(), redirects: true), or: Supabase.Auth.Failure.refusal)
    }
}

extension SupabaseAuthContracts.API.Callback {
    public enum Reply {}
}

extension SupabaseAuthContracts.API.Callback.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Callback.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Callback.Reply.GetHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.Callback.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension SupabaseAuthContracts.API.Callback.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SupabaseAuthContracts.API.Callback.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
