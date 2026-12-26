###### Class okhttp3.internal.CommonHttpUrl (okhttp3.internal.CommonHttpUrl)
.class public final Lokhttp3/internal/CommonHttpUrl;
.super Ljava/lang/Object;
.source "-HttpUrlCommon.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\n-HttpUrlCommon.kt\nKotlin\n*S Kotlin\n*F\n+ 1 -HttpUrlCommon.kt\nokhttp3/internal/CommonHttpUrl\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,905:1\n1#2:906\n1549#3:907\n1620#3,3:908\n1549#3:911\n1620#3,3:912\n*S KotlinDebug\n*F\n+ 1 -HttpUrlCommon.kt\nokhttp3/internal/CommonHttpUrl\n*L\n597#1:907\n597#1:908,3\n598#1:911\n598#1:912,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0019\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\"\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008-\n\u0002\u0010\u0002\n\u0002\u0008)\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010!\n\u0002\u0008\u0004\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u00104\u001a\u00020)2\u0006\u00105\u001a\u00020\u0004H\u0007J%\u00106\u001a\u00020)2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000\u00a2\u0006\u0002\u0008:J%\u0010;\u001a\u00020)2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000\u00a2\u0006\u0002\u0008<J%\u0010=\u001a\u00020)2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000\u00a2\u0006\u0002\u0008>J\u0012\u0010?\u001a\u00020@*\u00020@2\u0006\u0010A\u001a\u00020\u0004J\u0012\u0010B\u001a\u00020@*\u00020@2\u0006\u0010C\u001a\u00020\u0004J\u001c\u0010D\u001a\u00020@*\u00020@2\u0006\u0010E\u001a\u00020\u00042\u0008\u0010F\u001a\u0004\u0018\u00010\u0004J\u0012\u0010G\u001a\u00020@*\u00020@2\u0006\u0010H\u001a\u00020\u0004J\u0012\u0010I\u001a\u00020@*\u00020@2\u0006\u0010J\u001a\u00020\u0004J\u001c\u0010I\u001a\u00020@*\u00020@2\u0006\u0010J\u001a\u00020\u00042\u0006\u0010K\u001a\u00020%H\u0002J\u001c\u0010L\u001a\u00020@*\u00020@2\u0006\u0010M\u001a\u00020\u00042\u0008\u0010N\u001a\u0004\u0018\u00010\u0004J\n\u0010O\u001a\u00020\u0015*\u00020@J\u0014\u0010\u0014\u001a\u00020@*\u00020@2\u0008\u0010P\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\u0018\u001a\u00020@*\u00020@2\u0006\u0010Q\u001a\u00020\u0004J\u0012\u0010\u001a\u001a\u00020@*\u00020@2\u0006\u0010R\u001a\u00020\u0004J\u0014\u0010 \u001a\u00020@*\u00020@2\u0008\u0010S\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\"\u001a\u00020@*\u00020@2\u0006\u0010T\u001a\u00020\u0004J\u0014\u0010U\u001a\u00020%*\u00020\u00152\u0008\u0010V\u001a\u0004\u0018\u00010\u0001J\u0014\u0010W\u001a\u00020@*\u00020@2\u0008\u0010X\u001a\u0004\u0018\u00010\u0004J\n\u0010Y\u001a\u00020)*\u00020\u0015J\u0012\u0010Z\u001a\u00020@*\u00020@2\u0006\u0010[\u001a\u00020\u0004J\n\u0010\\\u001a\u00020@*\u00020\u0015J\u0014\u0010\\\u001a\u0004\u0018\u00010@*\u00020\u00152\u0006\u0010]\u001a\u00020\u0004J#\u0010^\u001a\u00020@*\u00020@2\u0008\u0010_\u001a\u0004\u0018\u00010\u00152\u0006\u00107\u001a\u00020\u0004H\u0000\u00a2\u0006\u0002\u0008`J\u0012\u0010a\u001a\u00020@*\u00020@2\u0006\u0010b\u001a\u00020\u0004J\u0012\u0010c\u001a\u00020@*\u00020@2\u0006\u0010d\u001a\u00020)J\u0014\u0010,\u001a\u00020@*\u00020@2\u0008\u0010e\u001a\u0004\u0018\u00010\u0004J\u0014\u0010f\u001a\u0004\u0018\u00010\u0004*\u00020\u00152\u0006\u0010M\u001a\u00020\u0004J\u0012\u0010g\u001a\u00020\u0004*\u00020\u00152\u0006\u0010h\u001a\u00020)J\u0014\u0010i\u001a\u0004\u0018\u00010\u0004*\u00020\u00152\u0006\u0010h\u001a\u00020)J\u001a\u0010j\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u001d*\u00020\u00152\u0006\u0010M\u001a\u00020\u0004J\u0011\u0010k\u001a\u00020\u0004*\u00020\u0015H\u0000\u00a2\u0006\u0002\u0008lJ\u0012\u0010m\u001a\u00020n*\u00020@2\u0006\u0010o\u001a\u00020\u0004J\u0012\u0010p\u001a\u00020@*\u00020@2\u0006\u0010E\u001a\u00020\u0004J\u0012\u0010q\u001a\u00020@*\u00020@2\u0006\u0010M\u001a\u00020\u0004J\u0012\u0010r\u001a\u00020@*\u00020@2\u0006\u0010h\u001a\u00020)J\u0014\u0010s\u001a\u0004\u0018\u00010\u0015*\u00020\u00152\u0006\u0010]\u001a\u00020\u0004J\u0012\u0010t\u001a\u00020@*\u00020@2\u0006\u00105\u001a\u00020\u0004J\u001a\u0010u\u001a\u00020@*\u00020@2\u0006\u0010h\u001a\u00020)2\u0006\u0010A\u001a\u00020\u0004J\u001c\u0010v\u001a\u00020@*\u00020@2\u0006\u0010E\u001a\u00020\u00042\u0008\u0010F\u001a\u0004\u0018\u00010\u0004J\u001a\u0010w\u001a\u00020@*\u00020@2\u0006\u0010h\u001a\u00020)2\u0006\u0010H\u001a\u00020\u0004J\u001c\u0010x\u001a\u00020@*\u00020@2\u0006\u0010M\u001a\u00020\u00042\u0008\u0010N\u001a\u0004\u0018\u00010\u0004J\u0011\u0010y\u001a\u00020\u0015*\u00020\u0004H\u0000\u00a2\u0006\u0002\u0008zJ\u0013\u0010{\u001a\u0004\u0018\u00010\u0015*\u00020\u0004H\u0000\u00a2\u0006\u0002\u0008|J\n\u0010}\u001a\u00020\u0004*\u00020\u0015J\u0011\u0010}\u001a\u00020\u0004*\u00020@H\u0000\u00a2\u0006\u0002\u0008~J\u0013\u0010\u007f\u001a\u00020@*\u00020@2\u0007\u0010\u0080\u0001\u001a\u00020\u0004J\u0013\u0010\u0081\u0001\u001a\u00020)*\u00020@H\u0000\u00a2\u0006\u0003\u0008\u0082\u0001J\u001b\u0010\u0083\u0001\u001a\u00020%*\u00020@2\u0006\u00107\u001a\u00020\u0004H\u0000\u00a2\u0006\u0003\u0008\u0084\u0001J\u001b\u0010\u0085\u0001\u001a\u00020%*\u00020@2\u0006\u00107\u001a\u00020\u0004H\u0000\u00a2\u0006\u0003\u0008\u0086\u0001J#\u0010\u0087\u0001\u001a\u00020%*\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000\u00a2\u0006\u0003\u0008\u0088\u0001J2\u0010\u0089\u0001\u001a\u00020\u0004*\u00020\u00042\u0008\u0008\u0002\u00108\u001a\u00020)2\u0008\u0008\u0002\u00109\u001a\u00020)2\t\u0008\u0002\u0010\u008a\u0001\u001a\u00020%H\u0000\u00a2\u0006\u0003\u0008\u008b\u0001J\u0013\u0010\u008c\u0001\u001a\u00020n*\u00020@H\u0000\u00a2\u0006\u0003\u0008\u008d\u0001J<\u0010\u008e\u0001\u001a\u00020n*\u00020@2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)2\u0007\u0010\u008f\u0001\u001a\u00020%2\u0006\u0010K\u001a\u00020%H\u0000\u00a2\u0006\u0003\u0008\u0090\u0001J,\u0010\u0091\u0001\u001a\u00020n*\u00020@2\u0006\u00107\u001a\u00020\u00042\u0007\u0010\u0092\u0001\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000\u00a2\u0006\u0003\u0008\u0093\u0001J#\u0010\u0094\u0001\u001a\u00020)*\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000\u00a2\u0006\u0003\u0008\u0095\u0001J(\u0010\u0096\u0001\u001a\u00020n*\u0008\u0012\u0004\u0012\u00020\u00040\u001d2\r\u0010\u0097\u0001\u001a\u00080\u0098\u0001j\u0003`\u0099\u0001H\u0000\u00a2\u0006\u0003\u0008\u009a\u0001J\u001c\u0010\u009b\u0001\u001a\u000b\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009c\u0001*\u00020\u0004H\u0000\u00a2\u0006\u0003\u0008\u009d\u0001J*\u0010\u009e\u0001\u001a\u00020n*\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u001d2\r\u0010\u0097\u0001\u001a\u00080\u0098\u0001j\u0003`\u0099\u0001H\u0000\u00a2\u0006\u0003\u0008\u009f\u0001R\u000e\u0010\u0003\u001a\u00020\u0004X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0080T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u0008X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u0004X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0080T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0014\u001a\u0004\u0018\u00010\u0004*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u0016\u0010\u0017R\u0015\u0010\u0018\u001a\u00020\u0004*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u0017R\u0015\u0010\u001a\u001a\u00020\u0004*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u001b\u0010\u0017R\u001b\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u001d*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008\u001e\u0010\u001fR\u0017\u0010 \u001a\u0004\u0018\u00010\u0004*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008!\u0010\u0017R\u0015\u0010\"\u001a\u00020\u0004*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008#\u0010\u0017R\u0015\u0010$\u001a\u00020%*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008&\u0010\'R\u0015\u0010(\u001a\u00020)*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008*\u0010+R\u0017\u0010,\u001a\u0004\u0018\u00010\u0004*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u0008-\u0010\u0017R\u001b\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u00040/*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u00080\u00101R\u0015\u00102\u001a\u00020)*\u00020\u00158F\u00a2\u0006\u0006\u001a\u0004\u00083\u0010+\u00a8\u0006\u00a0\u0001"
    }
    d2 = {
        "Lokhttp3/internal/CommonHttpUrl;",
        "",
        "()V",
        "FORM_ENCODE_SET",
        "",
        "FRAGMENT_ENCODE_SET",
        "FRAGMENT_ENCODE_SET_URI",
        "HEX_DIGITS",
        "",
        "getHEX_DIGITS$okhttp",
        "()[C",
        "INVALID_HOST",
        "PASSWORD_ENCODE_SET",
        "PATH_SEGMENT_ENCODE_SET",
        "PATH_SEGMENT_ENCODE_SET_URI",
        "QUERY_COMPONENT_ENCODE_SET",
        "QUERY_COMPONENT_ENCODE_SET_URI",
        "QUERY_COMPONENT_REENCODE_SET",
        "QUERY_ENCODE_SET",
        "USERNAME_ENCODE_SET",
        "commonEncodedFragment",
        "Lokhttp3/HttpUrl;",
        "getCommonEncodedFragment",
        "(Lokhttp3/HttpUrl;)Ljava/lang/String;",
        "commonEncodedPassword",
        "getCommonEncodedPassword",
        "commonEncodedPath",
        "getCommonEncodedPath",
        "commonEncodedPathSegments",
        "",
        "getCommonEncodedPathSegments",
        "(Lokhttp3/HttpUrl;)Ljava/util/List;",
        "commonEncodedQuery",
        "getCommonEncodedQuery",
        "commonEncodedUsername",
        "getCommonEncodedUsername",
        "commonIsHttps",
        "",
        "getCommonIsHttps",
        "(Lokhttp3/HttpUrl;)Z",
        "commonPathSize",
        "",
        "getCommonPathSize",
        "(Lokhttp3/HttpUrl;)I",
        "commonQuery",
        "getCommonQuery",
        "commonQueryParameterNames",
        "",
        "getCommonQueryParameterNames",
        "(Lokhttp3/HttpUrl;)Ljava/util/Set;",
        "commonQuerySize",
        "getCommonQuerySize",
        "commonDefaultPort",
        "scheme",
        "parsePort",
        "input",
        "pos",
        "limit",
        "parsePort$okhttp",
        "portColonOffset",
        "portColonOffset$okhttp",
        "schemeDelimiterOffset",
        "schemeDelimiterOffset$okhttp",
        "commonAddEncodedPathSegment",
        "Lokhttp3/HttpUrl$Builder;",
        "encodedPathSegment",
        "commonAddEncodedPathSegments",
        "encodedPathSegments",
        "commonAddEncodedQueryParameter",
        "encodedName",
        "encodedValue",
        "commonAddPathSegment",
        "pathSegment",
        "commonAddPathSegments",
        "pathSegments",
        "alreadyEncoded",
        "commonAddQueryParameter",
        "name",
        "value",
        "commonBuild",
        "encodedFragment",
        "encodedPassword",
        "encodedPath",
        "encodedQuery",
        "encodedUsername",
        "commonEquals",
        "other",
        "commonFragment",
        "fragment",
        "commonHashCode",
        "commonHost",
        "host",
        "commonNewBuilder",
        "link",
        "commonParse",
        "base",
        "commonParse$okhttp",
        "commonPassword",
        "password",
        "commonPort",
        "port",
        "query",
        "commonQueryParameter",
        "commonQueryParameterName",
        "index",
        "commonQueryParameterValue",
        "commonQueryParameterValues",
        "commonRedact",
        "commonRedact$okhttp",
        "commonRemoveAllCanonicalQueryParameters",
        "",
        "canonicalName",
        "commonRemoveAllEncodedQueryParameters",
        "commonRemoveAllQueryParameters",
        "commonRemovePathSegment",
        "commonResolve",
        "commonScheme",
        "commonSetEncodedPathSegment",
        "commonSetEncodedQueryParameter",
        "commonSetPathSegment",
        "commonSetQueryParameter",
        "commonToHttpUrl",
        "commonToHttpUrl$okhttp",
        "commonToHttpUrlOrNull",
        "commonToHttpUrlOrNull$okhttp",
        "commonToString",
        "commonToString$okhttp",
        "commonUsername",
        "username",
        "effectivePort",
        "effectivePort$okhttp",
        "isDot",
        "isDot$okhttp",
        "isDotDot",
        "isDotDot$okhttp",
        "isPercentEncoded",
        "isPercentEncoded$okhttp",
        "percentDecode",
        "plusIsSpace",
        "percentDecode$okhttp",
        "pop",
        "pop$okhttp",
        "push",
        "addTrailingSlash",
        "push$okhttp",
        "resolvePath",
        "startPos",
        "resolvePath$okhttp",
        "slashCount",
        "slashCount$okhttp",
        "toPathString",
        "out",
        "Ljava/lang/StringBuilder;",
        "Lkotlin/text/StringBuilder;",
        "toPathString$okhttp",
        "toQueryNamesAndValues",
        "",
        "toQueryNamesAndValues$okhttp",
        "toQueryString",
        "toQueryString$okhttp",
        "okhttp"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final FORM_ENCODE_SET:Ljava/lang/String; = " !\"#$&\'()+,/:;<=>?@[\\]^`{|}~"

.field private static final FRAGMENT_ENCODE_SET:Ljava/lang/String; = ""

.field public static final FRAGMENT_ENCODE_SET_URI:Ljava/lang/String; = " \"#<>\\^`{|}"

.field private static final HEX_DIGITS:[C

.field public static final INSTANCE:Lokhttp3/internal/CommonHttpUrl;

.field public static final INVALID_HOST:Ljava/lang/String; = "Invalid URL host"

.field private static final PASSWORD_ENCODE_SET:Ljava/lang/String; = " \"\':;<=>@[]^`{}|/\\?#"

.field private static final PATH_SEGMENT_ENCODE_SET:Ljava/lang/String; = " \"<>^`{}|/\\?#"

.field public static final PATH_SEGMENT_ENCODE_SET_URI:Ljava/lang/String; = "[]"

.field private static final QUERY_COMPONENT_ENCODE_SET:Ljava/lang/String; = " !\"#$&\'(),/:;<=>?@[]\\^`{|}~"

.field public static final QUERY_COMPONENT_ENCODE_SET_URI:Ljava/lang/String; = "\\^`{|}"

.field private static final QUERY_COMPONENT_REENCODE_SET:Ljava/lang/String; = " \"\'<>#&="

.field private static final QUERY_ENCODE_SET:Ljava/lang/String; = " \"\'<>#"

.field private static final USERNAME_ENCODE_SET:Ljava/lang/String; = " \"\':;<=>@[]^`{}|/\\?#"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lokhttp3/internal/CommonHttpUrl;

    invoke-direct {v0}, Lokhttp3/internal/CommonHttpUrl;-><init>()V

    sput-object v0, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    const/16 v0, 0x10

    .line 47
    new-array v0, v0, [C

    fill-array-data v0, :array_12

    sput-object v0, Lokhttp3/internal/CommonHttpUrl;->HEX_DIGITS:[C

    return-void

    nop

    :array_12
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final commonAddPathSegments(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Z)Lokhttp3/HttpUrl$Builder;
    .registers 13

    const/4 v0, 0x0

    move v4, v0

    .line 334
    :cond_2
    const-string v1, "/\\"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {p2, v1, v4, v2}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v8

    .line 335
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v8, v1, :cond_15

    const/4 v1, 0x1

    move v6, v1

    goto :goto_16

    :cond_15
    move v6, v0

    .line 336
    :goto_16
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    move-object v2, p1

    move-object v3, p2

    move v5, v8

    move v7, p3

    invoke-virtual/range {v1 .. v7}, Lokhttp3/internal/CommonHttpUrl;->push$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;IIZZ)V

    add-int/lit8 v4, v8, 0x1

    .line 338
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-le v4, v1, :cond_2

    return-object p1
.end method

.method public static final commonDefaultPort(Ljava/lang/String;)I
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "scheme"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    const-string v0, "http"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 p0, 0x50

    goto :goto_1c

    .line 234
    :cond_10
    const-string v0, "https"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1b

    const/16 p0, 0x1bb

    goto :goto_1c

    :cond_1b
    const/4 p0, -0x1

    :goto_1c
    return p0
.end method

.method public static synthetic percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;
    .registers 8

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_6

    move p2, v0

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_e

    .line 285
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    :cond_e
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_13

    move p4, v0

    .line 283
    :cond_13
    invoke-virtual {p0, p1, p2, p3, p4}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final commonAddEncodedPathSegment(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 11

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedPathSegment"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 320
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v7}, Lokhttp3/internal/CommonHttpUrl;->push$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;IIZZ)V

    return-object p1
.end method

.method public final commonAddEncodedPathSegments(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedPathSegments"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 329
    invoke-direct {p0, p1, p2, v0}, Lokhttp3/internal/CommonHttpUrl;->commonAddPathSegments(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Z)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final commonAddEncodedQueryParameter(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 16

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 402
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedQueryNamesAndValues$okhttp(Ljava/util/List;)V

    .line 403
    :cond_1a
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x53

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\'<>#&="

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 408
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    if-eqz p3, :cond_52

    sget-object v0, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v9, 0x53

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, " \"\'<>#&="

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v1, p3

    invoke-static/range {v0 .. v10}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    goto :goto_53

    :cond_52
    const/4 p3, 0x0

    :goto_53
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public final commonAddPathSegment(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 11

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pathSegment"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 310
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v7}, Lokhttp3/internal/CommonHttpUrl;->push$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;IIZZ)V

    return-object p1
.end method

.method public final commonAddPathSegments(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pathSegments"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 317
    invoke-direct {p0, p1, p2, v0}, Lokhttp3/internal/CommonHttpUrl;->commonAddPathSegments(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Z)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final commonAddQueryParameter(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 16

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedQueryNamesAndValues$okhttp(Ljava/util/List;)V

    .line 390
    :cond_1a
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x5b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " !\"#$&\'(),/:;<=>?@[]\\^`{|}~"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 394
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    if-eqz p3, :cond_52

    sget-object v0, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v9, 0x5b

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, " !\"#$&\'(),/:;<=>?@[]\\^`{|}~"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v1, p3

    invoke-static/range {v0 .. v10}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    goto :goto_53

    :cond_52
    const/4 p3, 0x0

    :goto_53
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public final commonBuild(Lokhttp3/HttpUrl$Builder;)Lokhttp3/HttpUrl;
    .registers 20

    const-string v0, "<this>"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 592
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_ce

    .line 593
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedUsername$okhttp()Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x7

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v9}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 594
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPassword$okhttp()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x7

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p0

    invoke-static/range {v4 .. v10}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 595
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getHost$okhttp()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c6

    .line 596
    invoke-virtual/range {p0 .. p1}, Lokhttp3/internal/CommonHttpUrl;->effectivePort$okhttp(Lokhttp3/HttpUrl$Builder;)I

    move-result v6

    .line 597
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 907
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 908
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_67

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 909
    move-object v11, v9

    check-cast v11, Ljava/lang/String;

    .line 597
    sget-object v10, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    const/4 v15, 0x7

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v10 .. v16}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 909
    invoke-interface {v7, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    .line 910
    :cond_67
    check-cast v7, Ljava/util/List;

    .line 598
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    const/4 v9, 0x0

    if-eqz v0, :cond_a7

    check-cast v0, Ljava/lang/Iterable;

    .line 911
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v0, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v10, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .line 912
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_81
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 913
    move-object v12, v8

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_9e

    .line 598
    sget-object v11, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    const/16 v16, 0x3

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    invoke-static/range {v11 .. v17}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_9f

    :cond_9e
    move-object v8, v9

    .line 913
    :goto_9f
    invoke-interface {v10, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_81

    .line 914
    :cond_a3
    check-cast v10, Ljava/util/List;

    move-object v8, v10

    goto :goto_a8

    :cond_a7
    move-object v8, v9

    .line 599
    :goto_a8
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedFragment$okhttp()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_bb

    const/4 v15, 0x7

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v10, p0

    invoke-static/range {v10 .. v16}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 600
    :cond_bb
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 591
    new-instance v0, Lokhttp3/HttpUrl;

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Lokhttp3/HttpUrl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 595
    :cond_c6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "host == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 592
    :cond_ce
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "scheme == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final commonEncodedFragment(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_1a

    .line 464
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x33

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1b

    :cond_1a
    const/4 p2, 0x0

    :goto_1b
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedFragment$okhttp(Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonEncodedPassword(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedPassword"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x73

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedPassword$okhttp(Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonEncodedPath(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 7

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 368
    const-string v2, "/"

    const/4 v3, 0x0

    invoke-static {p2, v2, v3, v0, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 369
    sget-object v0, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, p1, p2, v3, v1}, Lokhttp3/internal/CommonHttpUrl;->resolvePath$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;II)V

    return-object p1

    .line 368
    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "unexpected encodedPath: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final commonEncodedQuery(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_22

    .line 380
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x53

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\'<>#"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_22

    .line 384
    sget-object v0, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v0, p2}, Lokhttp3/internal/CommonHttpUrl;->toQueryNamesAndValues$okhttp(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    goto :goto_23

    :cond_22
    const/4 p2, 0x0

    .line 380
    :goto_23
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedQueryNamesAndValues$okhttp(Ljava/util/List;)V

    return-object p1
.end method

.method public final commonEncodedUsername(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedUsername"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 256
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x73

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedUsername$okhttp(Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonEquals(Lokhttp3/HttpUrl;Ljava/lang/Object;)Z
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    instance-of v0, p2, Lokhttp3/HttpUrl;

    if-eqz v0, :cond_1b

    check-cast p2, Lokhttp3/HttpUrl;

    invoke-virtual {p2}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    return p1
.end method

.method public final commonFragment(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_1a

    .line 457
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x3b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_1b

    :cond_1a
    const/4 p2, 0x0

    :goto_1b
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedFragment$okhttp(Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonHashCode(Lokhttp3/HttpUrl;)I
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 224
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    return p1
.end method

.method public final commonHost(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 11

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "host"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 278
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v7}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/internal/_HostnamesCommonKt;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 280
    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->setHost$okhttp(Ljava/lang/String;)V

    return-object p1

    .line 279
    :cond_20
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unexpected host: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final commonNewBuilder(Lokhttp3/HttpUrl;)Lokhttp3/HttpUrl$Builder;
    .registers 5

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    new-instance v0, Lokhttp3/HttpUrl$Builder;

    invoke-direct {v0}, Lokhttp3/HttpUrl$Builder;-><init>()V

    .line 199
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->setScheme$okhttp(Ljava/lang/String;)V

    .line 200
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->encodedUsername()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->setEncodedUsername$okhttp(Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->encodedPassword()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->setEncodedPassword$okhttp(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->setHost$okhttp(Ljava/lang/String;)V

    .line 204
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->port()I

    move-result v1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lokhttp3/internal/CommonHttpUrl;->commonDefaultPort(Ljava/lang/String;)I

    move-result v2

    if-eq v1, v2, :cond_39

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->port()I

    move-result v1

    goto :goto_3a

    :cond_39
    const/4 v1, -0x1

    :goto_3a
    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->setPort$okhttp(I)V

    .line 205
    invoke-virtual {v0}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 206
    invoke-virtual {v0}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->encodedPathSegments()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 207
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->encodedQuery()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Builder;->encodedQuery(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 208
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->encodedFragment()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lokhttp3/HttpUrl$Builder;->setEncodedFragment$okhttp(Ljava/lang/String;)V

    return-object v0
.end method

.method public final commonNewBuilder(Lokhttp3/HttpUrl;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "link"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    :try_start_a
    new-instance v0, Lokhttp3/HttpUrl$Builder;

    invoke-direct {v0}, Lokhttp3/HttpUrl$Builder;-><init>()V

    invoke-virtual {v0, p1, p2}, Lokhttp3/HttpUrl$Builder;->parse$okhttp(Lokhttp3/HttpUrl;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p1
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_13} :catch_14

    goto :goto_15

    :catch_14
    const/4 p1, 0x0

    :goto_15
    return-object p1
.end method

.method public final commonParse$okhttp(Lokhttp3/HttpUrl$Builder;Lokhttp3/HttpUrl;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 29

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v6, p3

    const-string v0, "<this>"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "input"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    .line 667
    invoke-static {v6, v0, v0, v1, v2}, Lokhttp3/internal/_UtilCommonKt;->indexOfFirstNonAsciiWhitespace$default(Ljava/lang/String;IIILjava/lang/Object;)I

    move-result v1

    const/4 v3, 0x2

    .line 668
    invoke-static {v6, v1, v0, v3, v2}, Lokhttp3/internal/_UtilCommonKt;->indexOfLastNonAsciiWhitespace$default(Ljava/lang/String;IIILjava/lang/Object;)I

    move-result v5

    .line 671
    invoke-virtual {v7, v6, v1, v5}, Lokhttp3/internal/CommonHttpUrl;->schemeDelimiterOffset$okhttp(Ljava/lang/String;II)I

    move-result v2

    .line 672
    const-string v4, "substring(...)"

    const/4 v15, 0x1

    const/4 v14, -0x1

    if-eq v2, v14, :cond_68

    .line 674
    const-string v9, "https:"

    invoke-static {v6, v9, v1, v15}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v9

    if-eqz v9, :cond_36

    .line 675
    const-string v2, "https"

    invoke-virtual {v8, v2}, Lokhttp3/HttpUrl$Builder;->setScheme$okhttp(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x6

    goto :goto_71

    .line 678
    :cond_36
    const-string v9, "http:"

    invoke-static {v6, v9, v1, v15}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v9

    if-eqz v9, :cond_46

    .line 679
    const-string v2, "http"

    invoke-virtual {v8, v2}, Lokhttp3/HttpUrl$Builder;->setScheme$okhttp(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x5

    goto :goto_71

    .line 682
    :cond_46
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Expected URL scheme \'http\' or \'https\' but was \'"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 683
    invoke-virtual {v6, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 682
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x27

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_68
    if-eqz p2, :cond_2c0

    .line 686
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lokhttp3/HttpUrl$Builder;->setScheme$okhttp(Ljava/lang/String;)V

    .line 696
    :goto_71
    invoke-virtual {v7, v6, v1, v5}, Lokhttp3/internal/CommonHttpUrl;->slashCount$okhttp(Ljava/lang/String;II)I

    move-result v2

    const/16 v13, 0x3f

    const/16 v12, 0x23

    if-ge v2, v3, :cond_d1

    if-eqz p2, :cond_d1

    .line 697
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8c

    goto :goto_d1

    .line 776
    :cond_8c
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->encodedUsername()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedUsername$okhttp(Ljava/lang/String;)V

    .line 777
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->encodedPassword()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedPassword$okhttp(Ljava/lang/String;)V

    .line 778
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setHost$okhttp(Ljava/lang/String;)V

    .line 779
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->port()I

    move-result v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setPort$okhttp(I)V

    .line 780
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 781
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->encodedPathSegments()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eq v1, v5, :cond_c4

    .line 782
    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v12, :cond_cb

    .line 783
    :cond_c4
    invoke-virtual/range {p2 .. p2}, Lokhttp3/HttpUrl;->encodedQuery()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->encodedQuery(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    :cond_cb
    move-object v13, v6

    move/from16 v23, v15

    move v15, v5

    goto/16 :goto_235

    :cond_d1
    :goto_d1
    add-int/2addr v1, v2

    move v11, v1

    move v1, v0

    .line 709
    :goto_d4
    const-string v2, "@/\\?#"

    invoke-static {v6, v2, v11, v5}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v3

    if-eq v3, v5, :cond_e1

    .line 711
    invoke-virtual {v6, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    goto :goto_e2

    :cond_e1
    move v2, v14

    :goto_e2
    if-eq v2, v14, :cond_1a7

    if-eq v2, v12, :cond_1a7

    const/16 v9, 0x2f

    if-eq v2, v9, :cond_1a7

    const/16 v9, 0x5c

    if-eq v2, v9, :cond_1a7

    if-eq v2, v13, :cond_1a7

    const/16 v9, 0x40

    if-eq v2, v9, :cond_f5

    goto :goto_d4

    .line 718
    :cond_f5
    const-string v2, "%40"

    if-nez v0, :cond_169

    const/16 v9, 0x3a

    .line 719
    invoke-static {v6, v9, v11, v3}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v10

    .line 720
    sget-object v9, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v18, 0x70

    const/16 v19, 0x0

    const-string v16, " \"\':;<=>@[]^`{}|/\\?#"

    const/16 v17, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move/from16 p2, v10

    move-object/from16 v10, p3

    move/from16 v12, p2

    move-object/from16 v13, v16

    move/from16 v14, v17

    move/from16 v23, v15

    move/from16 v15, v20

    move/from16 v16, v21

    move/from16 v17, v22

    invoke-static/range {v9 .. v19}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    if-eqz v1, :cond_140

    .line 727
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedUsername$okhttp()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 726
    :cond_140
    invoke-virtual {v8, v9}, Lokhttp3/HttpUrl$Builder;->setEncodedUsername$okhttp(Ljava/lang/String;)V

    move/from16 v1, p2

    if-eq v1, v3, :cond_164

    .line 733
    sget-object v9, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    add-int/lit8 v11, v1, 0x1

    const/16 v18, 0x70

    const/16 v19, 0x0

    const-string v13, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v10, p3

    move v12, v3

    invoke-static/range {v9 .. v19}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedPassword$okhttp(Ljava/lang/String;)V

    move/from16 v15, v23

    goto :goto_165

    :cond_164
    move v15, v0

    :goto_165
    move v0, v15

    move/from16 v1, v23

    goto :goto_19c

    :cond_169
    move/from16 v23, v15

    .line 742
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPassword$okhttp()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v9, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v18, 0x70

    const/16 v19, 0x0

    const-string v13, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v10, p3

    move v12, v3

    invoke-static/range {v9 .. v19}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lokhttp3/HttpUrl$Builder;->setEncodedPassword$okhttp(Ljava/lang/String;)V

    :goto_19c
    add-int/lit8 v11, v3, 0x1

    move/from16 v15, v23

    const/16 v12, 0x23

    const/16 v13, 0x3f

    const/4 v14, -0x1

    goto/16 :goto_d4

    :cond_1a7
    move/from16 v23, v15

    .line 754
    invoke-virtual {v7, v6, v11, v3}, Lokhttp3/internal/CommonHttpUrl;->portColonOffset$okhttp(Ljava/lang/String;II)I

    move-result v9

    add-int/lit8 v10, v9, 0x1

    if-ge v10, v3, :cond_206

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v2, v11

    move v12, v3

    move v3, v9

    move-object/from16 v24, v4

    move v4, v15

    move v15, v5

    move v5, v13

    move-object v13, v6

    move-object v6, v14

    .line 756
    invoke-static/range {v0 .. v6}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/internal/_HostnamesCommonKt;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setHost$okhttp(Ljava/lang/String;)V

    .line 757
    invoke-virtual {v7, v13, v10, v12}, Lokhttp3/internal/CommonHttpUrl;->parsePort$okhttp(Ljava/lang/String;II)I

    move-result v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setPort$okhttp(I)V

    .line 758
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getPort$okhttp()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1de

    move-object/from16 v10, v24

    goto :goto_22e

    .line 759
    :cond_1de
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid URL port: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v10, v24

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 758
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_206
    move v12, v3

    move-object v10, v4

    move v15, v5

    move-object v13, v6

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move v2, v11

    move v3, v9

    .line 763
    invoke-static/range {v0 .. v6}, Lokhttp3/internal/CommonHttpUrl;->percentDecode$okhttp$default(Lokhttp3/internal/CommonHttpUrl;Ljava/lang/String;IIZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/internal/_HostnamesCommonKt;->toCanonicalHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setHost$okhttp(Ljava/lang/String;)V

    .line 764
    sget-object v0, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lokhttp3/HttpUrl$Companion;->defaultPort(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setPort$okhttp(I)V

    .line 766
    :goto_22e
    invoke-virtual/range {p1 .. p1}, Lokhttp3/HttpUrl$Builder;->getHost$okhttp()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_299

    move v1, v12

    .line 788
    :goto_235
    const-string v0, "?#"

    invoke-static {v13, v0, v1, v15}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v0

    .line 789
    invoke-virtual {v7, v8, v13, v1, v0}, Lokhttp3/internal/CommonHttpUrl;->resolvePath$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;II)V

    if-ge v0, v15, :cond_272

    .line 793
    invoke-virtual {v13, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x3f

    if-ne v1, v2, :cond_272

    const/16 v1, 0x23

    .line 794
    invoke-static {v13, v1, v0, v15}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v2

    .line 795
    sget-object v9, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    add-int/lit8 v11, v0, 0x1

    const/16 v18, 0x50

    const/16 v19, 0x0

    const-string v0, " \"\'<>#"

    const/4 v14, 0x1

    const/4 v3, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    move-object/from16 v10, p3

    move v12, v2

    move-object v4, v13

    move-object v13, v0

    move v5, v15

    move v15, v3

    invoke-static/range {v9 .. v19}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 801
    invoke-virtual {v7, v0}, Lokhttp3/internal/CommonHttpUrl;->toQueryNamesAndValues$okhttp(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 795
    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedQueryNamesAndValues$okhttp(Ljava/util/List;)V

    move v0, v2

    goto :goto_276

    :cond_272
    move-object v4, v13

    move v5, v15

    const/16 v1, 0x23

    :goto_276
    if-ge v0, v5, :cond_298

    .line 806
    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v1, :cond_298

    .line 807
    sget-object v9, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    add-int/lit8 v11, v0, 0x1

    const/16 v18, 0x30

    const/16 v19, 0x0

    const-string v13, ""

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    move-object/from16 v10, p3

    move v12, v5

    invoke-static/range {v9 .. v19}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Lokhttp3/HttpUrl$Builder;->setEncodedFragment$okhttp(Ljava/lang/String;)V

    :cond_298
    return-object v8

    :cond_299
    move-object v4, v13

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid URL host: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 766
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2c0
    move-object v4, v6

    .line 688
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :cond_2e0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2e1

    :cond_2e0
    move-object v0, v4

    .line 689
    :goto_2e1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 690
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Expected URL scheme \'http\' or \'https\' but no scheme was found for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 689
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final commonPassword(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "password"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 263
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x7b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedPassword$okhttp(Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonPort(Lokhttp3/HttpUrl$Builder;I)Lokhttp3/HttpUrl$Builder;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-gt v0, p2, :cond_10

    const/high16 v0, 0x10000

    if-ge p2, v0, :cond_10

    .line 305
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setPort$okhttp(I)V

    return-object p1

    .line 304
    :cond_10
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "unexpected port: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final commonQuery(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_22

    .line 373
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x5b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\'<>#"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_22

    .line 376
    sget-object v0, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v0, p2}, Lokhttp3/internal/CommonHttpUrl;->toQueryNamesAndValues$okhttp(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    goto :goto_23

    :cond_22
    const/4 p2, 0x0

    .line 373
    :goto_23
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedQueryNamesAndValues$okhttp(Ljava/util/List;)V

    return-object p1
.end method

.method public final commonQueryParameter(Lokhttp3/HttpUrl;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    return-object v1

    .line 126
    :cond_12
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Lkotlin/ranges/IntProgression;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v2

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v3

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v0

    if-lez v0, :cond_36

    if-le v2, v3, :cond_3a

    :cond_36
    if-gez v0, :cond_59

    if-gt v3, v2, :cond_59

    .line 127
    :cond_3a
    :goto_3a
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_55

    .line 128
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p1

    add-int/lit8 v2, v2, 0x1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_55
    if-eq v2, v3, :cond_59

    add-int/2addr v2, v0

    goto :goto_3a

    :cond_59
    return-object v1
.end method

.method public final commonQueryParameterName(Lokhttp3/HttpUrl;I)Ljava/lang/String;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 157
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p1

    mul-int/lit8 p2, p2, 0x2

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 156
    :cond_1b
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final commonQueryParameterValue(Lokhttp3/HttpUrl;I)Ljava/lang/String;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 162
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p1

    mul-int/lit8 p2, p2, 0x2

    add-int/lit8 p2, p2, 0x1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 161
    :cond_1a
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final commonQueryParameterValues(Lokhttp3/HttpUrl;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/HttpUrl;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_15

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 146
    :cond_15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 147
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Lkotlin/ranges/IntProgression;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v2

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v3

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v1

    if-lez v1, :cond_40

    if-le v2, v3, :cond_44

    :cond_40
    if-gez v1, :cond_63

    if-gt v3, v2, :cond_63

    .line 148
    :cond_44
    :goto_44
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 149
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v4

    add-int/lit8 v5, v2, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5f
    if-eq v2, v3, :cond_63

    add-int/2addr v2, v1

    goto :goto_44

    .line 152
    :cond_63
    invoke-static {v0}, Lokhttp3/internal/_UtilCommonKt;->readOnly(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final commonRedact$okhttp(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    const-string v0, "/..."

    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl;->newBuilder(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 188
    const-string v0, ""

    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->username(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    .line 189
    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->password(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    .line 190
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object p1

    .line 191
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final commonRemoveAllCanonicalQueryParameters(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)V
    .registers 7

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "canonicalName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 444
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-static {v0, v1, v2}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v1

    if-gt v1, v0, :cond_5d

    .line 445
    :goto_1f
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_58

    .line 446
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int/lit8 v3, v0, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 447
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 448
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_58

    const/4 p2, 0x0

    .line 449
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedQueryNamesAndValues$okhttp(Ljava/util/List;)V

    return-void

    :cond_58
    if-eq v0, v1, :cond_5d

    add-int/lit8 v0, v0, -0x2

    goto :goto_1f

    :cond_5d
    return-void
.end method

.method public final commonRemoveAllEncodedQueryParameters(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 435
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_11

    return-object p1

    .line 436
    :cond_11
    sget-object v0, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x53

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\'<>#&="

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lokhttp3/internal/CommonHttpUrl;->commonRemoveAllCanonicalQueryParameters(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonRemoveAllQueryParameters(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 426
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_11

    return-object p1

    .line 427
    :cond_11
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x5b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " !\"#$&\'(),/:;<=>?@[]\\^`{|}~"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 431
    sget-object v0, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v0, p1, p2}, Lokhttp3/internal/CommonHttpUrl;->commonRemoveAllCanonicalQueryParameters(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonRemovePathSegment(Lokhttp3/HttpUrl$Builder;I)Lokhttp3/HttpUrl$Builder;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 361
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 362
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 363
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object p2

    const-string v0, ""

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1f
    return-object p1
.end method

.method public final commonResolve(Lokhttp3/HttpUrl;Ljava/lang/String;)Lokhttp3/HttpUrl;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "link"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl;->newBuilder(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object p1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    return-object p1
.end method

.method public final commonScheme(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 6

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scheme"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 245
    const-string v0, "http"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->setScheme$okhttp(Ljava/lang/String;)V

    goto :goto_22

    .line 246
    :cond_17
    const-string v0, "https"

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p1, v0}, Lokhttp3/HttpUrl$Builder;->setScheme$okhttp(Ljava/lang/String;)V

    :goto_22
    return-object p1

    .line 247
    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unexpected scheme: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final commonSetEncodedPathSegment(Lokhttp3/HttpUrl$Builder;ILjava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 16

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedPathSegment"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 350
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x73

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"<>^`{}|/\\?#"

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p3

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 354
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 355
    sget-object p2, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {p2, p1, v0}, Lokhttp3/internal/CommonHttpUrl;->isDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    invoke-virtual {p2, p1, v0}, Lokhttp3/internal/CommonHttpUrl;->isDotDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_32

    return-object p1

    .line 356
    :cond_32
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "unexpected path segment: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 355
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final commonSetEncodedQueryParameter(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 5

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodedName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 421
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->removeAllEncodedQueryParameters(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 422
    invoke-virtual {p1, p2, p3}, Lokhttp3/HttpUrl$Builder;->addEncodedQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    return-object p1
.end method

.method public final commonSetPathSegment(Lokhttp3/HttpUrl$Builder;ILjava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 16

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pathSegment"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 342
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x7b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"<>^`{}|/\\?#"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p3

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 343
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v1, p1, v0}, Lokhttp3/internal/CommonHttpUrl;->isDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_32

    invoke-virtual {v1, p1, v0}, Lokhttp3/internal/CommonHttpUrl;->isDotDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    .line 346
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 344
    :cond_32
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "unexpected path segment: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 343
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final commonSetQueryParameter(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 5

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 416
    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->removeAllQueryParameters(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 417
    invoke-virtual {p1, p2, p3}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    return-object p1
.end method

.method public final commonToHttpUrl$okhttp(Ljava/lang/String;)Lokhttp3/HttpUrl;
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 895
    new-instance v0, Lokhttp3/HttpUrl$Builder;

    invoke-direct {v0}, Lokhttp3/HttpUrl$Builder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lokhttp3/HttpUrl$Builder;->parse$okhttp(Lokhttp3/HttpUrl;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object p1

    return-object p1
.end method

.method public final commonToHttpUrlOrNull$okhttp(Ljava/lang/String;)Lokhttp3/HttpUrl;
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 899
    :try_start_5
    invoke-virtual {p0, p1}, Lokhttp3/internal/CommonHttpUrl;->commonToHttpUrl$okhttp(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object p1
    :try_end_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    const/4 p1, 0x0

    :goto_b
    return-object p1
.end method

.method public final commonToString(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final commonToString$okhttp(Lokhttp3/HttpUrl$Builder;)Ljava/lang/String;
    .registers 8

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 608
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 609
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 610
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    const-string v1, "://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_22

    .line 613
    :cond_1d
    const-string v1, "//"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 616
    :goto_22
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedUsername$okhttp()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v2, 0x3a

    if-lez v1, :cond_31

    goto :goto_3d

    :cond_31
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPassword$okhttp()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_5f

    .line 617
    :goto_3d
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedUsername$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPassword$okhttp()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_5a

    .line 619
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 620
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPassword$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5a
    const/16 v1, 0x40

    .line 622
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 625
    :cond_5f
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getHost$okhttp()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_90

    .line 626
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getHost$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_89

    const/16 v1, 0x5b

    .line 628
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 629
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getHost$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    .line 630
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_90

    .line 632
    :cond_89
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getHost$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    :cond_90
    :goto_90
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getPort$okhttp()I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_9d

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_be

    .line 637
    :cond_9d
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v1, p1}, Lokhttp3/internal/CommonHttpUrl;->effectivePort$okhttp(Lokhttp3/HttpUrl$Builder;)I

    move-result v1

    .line 638
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b8

    sget-object v3, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lokhttp3/HttpUrl$Companion;->defaultPort(Ljava/lang/String;)I

    move-result v3

    if-eq v1, v3, :cond_be

    .line 639
    :cond_b8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 640
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 644
    :cond_be
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lokhttp3/internal/CommonHttpUrl;->toPathString$okhttp(Ljava/util/List;Ljava/lang/StringBuilder;)V

    .line 646
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_dc

    const/16 v2, 0x3f

    .line 647
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 648
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v0}, Lokhttp3/internal/CommonHttpUrl;->toQueryString$okhttp(Ljava/util/List;Ljava/lang/StringBuilder;)V

    .line 651
    :cond_dc
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedFragment$okhttp()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_ee

    const/16 v1, 0x23

    .line 652
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 653
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedFragment$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    :cond_ee
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final commonUsername(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    .registers 15

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "username"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 252
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v10, 0x7b

    const/4 v11, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lokhttp3/HttpUrl$Builder;->setEncodedUsername$okhttp(Ljava/lang/String;)V

    return-object p1
.end method

.method public final effectivePort$okhttp(Lokhttp3/HttpUrl$Builder;)I
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 605
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getPort$okhttp()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_11

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getPort$okhttp()I

    move-result p1

    goto :goto_1e

    :cond_11
    sget-object v0, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getScheme$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, Lokhttp3/HttpUrl$Companion;->defaultPort(Ljava/lang/String;)I

    move-result p1

    :goto_1e
    return p1
.end method

.method public final getCommonEncodedFragment(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 9

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->fragment()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 p1, 0x0

    return-object p1

    .line 168
    :cond_d
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/16 v2, 0x23

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 169
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getCommonEncodedPassword(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 10

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->password()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_14

    const-string p1, ""

    return-object p1

    .line 74
    :cond_14
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v3, v0, 0x3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x3a

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 75
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/16 v3, 0x40

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v1

    .line 76
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getCommonEncodedPath(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 9

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v3, v0, 0x3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x2f

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    .line 84
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "?#"

    invoke-static {v1, v3, v0, v2}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v1

    .line 85
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getCommonEncodedPathSegments(Lokhttp3/HttpUrl;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/HttpUrl;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v3, v0, 0x3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x2f

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    .line 91
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "?#"

    invoke-static {v1, v3, v0, v2}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v1

    .line 92
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    :goto_38
    if-ge v0, v1, :cond_58

    add-int/lit8 v0, v0, 0x1

    .line 96
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2f

    invoke-static {v3, v4, v0, v1}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v3

    .line 97
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v4, "substring(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v0, v3

    goto :goto_38

    :cond_58
    return-object v2
.end method

.method public final getCommonEncodedQuery(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 9

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 p1, 0x0

    return-object p1

    .line 106
    :cond_d
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/16 v2, 0x3f

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 107
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x23

    invoke-static {v1, v3, v0, v2}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;CII)I

    move-result v1

    .line 108
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getCommonEncodedUsername(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 6

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->username()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_14

    const-string p1, ""

    return-object p1

    .line 66
    :cond_14
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    .line 67
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, ":@"

    invoke-static {v1, v3, v0, v2}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v1

    .line 68
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getUrl$okhttp()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final getCommonIsHttps(Lokhttp3/HttpUrl;)Z
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object p1

    const-string v0, "https"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final getCommonPathSize(Lokhttp3/HttpUrl;)I
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->pathSegments()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public final getCommonQuery(Lokhttp3/HttpUrl;)Ljava/lang/String;
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 p1, 0x0

    return-object p1

    .line 114
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 115
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lokhttp3/internal/CommonHttpUrl;->toQueryString$okhttp(Ljava/util/List;Ljava/lang/StringBuilder;)V

    .line 116
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getCommonQueryParameterNames(Lokhttp3/HttpUrl;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/HttpUrl;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_10

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 137
    :cond_10
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 138
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Lkotlin/ranges/IntProgression;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v2

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v3

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v1

    if-lez v1, :cond_39

    if-le v2, v3, :cond_3d

    :cond_39
    if-gez v1, :cond_4f

    if-gt v3, v2, :cond_4f

    .line 139
    :cond_3d
    :goto_3d
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    if-eq v2, v3, :cond_4f

    add-int/2addr v2, v1

    goto :goto_3d

    .line 141
    :cond_4f
    check-cast v0, Ljava/util/Set;

    invoke-static {v0}, Lokhttp3/internal/_UtilCommonKt;->readOnly(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public final getCommonQuerySize(Lokhttp3/HttpUrl;)I
    .registers 3

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->getQueryNamesAndValues$okhttp()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method public final getHEX_DIGITS$okhttp()[C
    .registers 2

    .line 46
    sget-object v0, Lokhttp3/internal/CommonHttpUrl;->HEX_DIGITS:[C

    return-object v0
.end method

.method public final isDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "input"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 504
    const-string p1, "."

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_1d

    const-string p1, "%2e"

    invoke-static {p2, p1, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :cond_1d
    :goto_1d
    return v0
.end method

.method public final isDotDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "input"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 508
    const-string p1, ".."

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_2d

    .line 509
    const-string p1, "%2e."

    invoke-static {p2, p1, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2d

    .line 510
    const-string p1, ".%2e"

    invoke-static {p2, p1, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_2d

    .line 511
    const-string p1, "%2e%2e"

    invoke-static {p2, p1, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x0

    :cond_2d
    :goto_2d
    return v0
.end method

.method public final isPercentEncoded$okhttp(Ljava/lang/String;II)Z
    .registers 6

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    add-int/lit8 v0, p2, 0x2

    if-ge v0, p3, :cond_29

    .line 890
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p3

    const/16 v1, 0x25

    if-ne p3, v1, :cond_29

    const/4 p3, 0x1

    add-int/2addr p2, p3

    .line 891
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    invoke-static {p2}, Lokhttp3/internal/_UtilCommonKt;->parseHexDigit(C)I

    move-result p2

    const/4 v1, -0x1

    if-eq p2, v1, :cond_29

    .line 892
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lokhttp3/internal/_UtilCommonKt;->parseHexDigit(C)I

    move-result p1

    if-eq p1, v1, :cond_29

    goto :goto_2a

    :cond_29
    const/4 p3, 0x0

    :goto_2a
    return p3
.end method

.method public final parsePort$okhttp(Ljava/lang/String;II)I
    .registers 16

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, -0x1

    .line 880
    :try_start_6
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const-string v5, ""

    const/16 v10, 0x78

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p1

    move v3, p2

    move v4, p3

    invoke-static/range {v1 .. v11}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 881
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_1c} :catch_24

    const/4 p2, 0x1

    if-gt p2, p1, :cond_24

    const/high16 p2, 0x10000

    if-ge p1, p2, :cond_24

    move v0, p1

    :catch_24
    :cond_24
    return v0
.end method

.method public final percentDecode$okhttp(Ljava/lang/String;IIZ)Ljava/lang/String;
    .registers 12

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move v4, p2

    :goto_6
    if-ge v4, p3, :cond_30

    .line 289
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x25

    if-eq v0, v1, :cond_1a

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_17

    if-eqz p4, :cond_17

    goto :goto_1a

    :cond_17
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 292
    :cond_1a
    :goto_1a
    new-instance v0, Lokio/Buffer;

    invoke-direct {v0}, Lokio/Buffer;-><init>()V

    .line 293
    invoke-virtual {v0, p1, p2, v4}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;II)Lokio/Buffer;

    .line 294
    sget-object v1, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    move-object v2, v0

    move-object v3, p1

    move v5, p3

    move v6, p4

    invoke-virtual/range {v1 .. v6}, Lokhttp3/internal/HttpUrlCommon;->writePercentDecoded$okhttp(Lokio/Buffer;Ljava/lang/String;IIZ)V

    .line 295
    invoke-virtual {v0}, Lokio/Buffer;->readUtf8()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 300
    :cond_30
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string p2, "substring(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final pop$okhttp(Lokhttp3/HttpUrl$Builder;)V
    .registers 4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 525
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 528
    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_43

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_43

    .line 529
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v0, p1, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4a

    .line 531
    :cond_43
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4a
    return-void
.end method

.method public final portColonOffset$okhttp(Ljava/lang/String;II)I
    .registers 6

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_5
    if-ge p2, p3, :cond_24

    .line 864
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_1c

    :cond_f
    add-int/lit8 p2, p2, 0x1

    if-ge p2, p3, :cond_21

    .line 867
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5d

    if-ne v0, v1, :cond_f

    goto :goto_21

    :cond_1c
    const/16 v1, 0x3a

    if-ne v0, v1, :cond_21

    return p2

    :cond_21
    :goto_21
    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    :cond_24
    return p3
.end method

.method public final push$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;IIZZ)V
    .registers 21

    move-object v0, p0

    move-object v1, p1

    const-string v2, "<this>"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "input"

    move-object/from16 v4, p2

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 480
    sget-object v3, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    const/16 v12, 0x70

    const/4 v13, 0x0

    const-string v7, " \"<>^`{}|/\\?#"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v8, p6

    invoke-static/range {v3 .. v13}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 486
    invoke-virtual {p0, p1, v2}, Lokhttp3/internal/CommonHttpUrl;->isDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_29

    return-void

    .line 489
    :cond_29
    invoke-virtual {p0, p1, v2}, Lokhttp3/internal/CommonHttpUrl;->isDotDot$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 490
    invoke-virtual {p0, p1}, Lokhttp3/internal/CommonHttpUrl;->pop$okhttp(Lokhttp3/HttpUrl$Builder;)V

    return-void

    .line 493
    :cond_33
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v3

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_5f

    .line 494
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v3

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v3, v4, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_66

    .line 496
    :cond_5f
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_66
    if-eqz p5, :cond_71

    .line 499
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v1

    const-string v2, ""

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_71
    return-void
.end method

.method public final resolvePath$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;II)V
    .registers 16

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "input"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-ne p3, p4, :cond_d

    return-void

    .line 542
    :cond_d
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    .line 543
    const-string v2, ""

    const/4 v3, 0x1

    if-eq v0, v1, :cond_2e

    const/16 v1, 0x5c

    if-ne v0, v1, :cond_1d

    goto :goto_2e

    .line 550
    :cond_1d
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-interface {v0, v1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_3e

    .line 545
    :cond_2e
    :goto_2e
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 546
    invoke-virtual {p1}, Lokhttp3/HttpUrl$Builder;->getEncodedPathSegments$okhttp()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    :cond_3e
    :goto_3e
    move v7, p3

    :goto_3f
    if-ge v7, p4, :cond_5a

    .line 556
    const-string p3, "/\\"

    invoke-static {p2, p3, v7, p4}, Lokhttp3/internal/_UtilCommonKt;->delimiterOffset(Ljava/lang/String;Ljava/lang/String;II)I

    move-result p3

    if-ge p3, p4, :cond_4b

    move v0, v3

    goto :goto_4c

    :cond_4b
    const/4 v0, 0x0

    :goto_4c
    const/4 v10, 0x1

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v8, p3

    move v9, v0

    .line 558
    invoke-virtual/range {v4 .. v10}, Lokhttp3/internal/CommonHttpUrl;->push$okhttp(Lokhttp3/HttpUrl$Builder;Ljava/lang/String;IIZZ)V

    if-eqz v0, :cond_3e

    add-int/lit8 v7, p3, 0x1

    goto :goto_3f

    :cond_5a
    return-void
.end method

.method public final schemeDelimiterOffset$okhttp(Ljava/lang/String;II)I
    .registers 10

    const-string v0, "input"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sub-int v0, p3, p2

    const/4 v1, 0x2

    const/4 v2, -0x1

    if-ge v0, v1, :cond_c

    return v2

    .line 827
    :cond_c
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x61

    .line 828
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    const/16 v4, 0x41

    if-ltz v3, :cond_22

    const/16 v3, 0x7a

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    if-lez v3, :cond_31

    :cond_22
    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    if-ltz v3, :cond_62

    const/16 v3, 0x5a

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v0

    if-lez v0, :cond_31

    goto :goto_62

    :cond_31
    :goto_31
    add-int/lit8 p2, p2, 0x1

    if-ge p2, p3, :cond_62

    .line 831
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-gt v1, v0, :cond_40

    const/16 v3, 0x7b

    if-ge v0, v3, :cond_40

    goto :goto_5e

    :cond_40
    if-gt v4, v0, :cond_47

    const/16 v3, 0x5b

    if-ge v0, v3, :cond_47

    goto :goto_5e

    :cond_47
    const/16 v3, 0x30

    const/16 v5, 0x3a

    if-gt v3, v0, :cond_50

    if-ge v0, v5, :cond_50

    goto :goto_5e

    :cond_50
    const/16 v3, 0x2b

    if-ne v0, v3, :cond_55

    goto :goto_5e

    :cond_55
    const/16 v3, 0x2d

    if-ne v0, v3, :cond_5a

    goto :goto_5e

    :cond_5a
    const/16 v3, 0x2e

    if-ne v0, v3, :cond_5f

    :goto_5e
    goto :goto_31

    :cond_5f
    if-ne v0, v5, :cond_62

    move v2, p2

    :cond_62
    :goto_62
    return v2
.end method

.method public final slashCount$okhttp(Ljava/lang/String;II)I
    .registers 7

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_6
    if-ge p2, p3, :cond_19

    .line 850
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5c

    if-eq v1, v2, :cond_14

    const/16 v2, 0x2f

    if-ne v1, v2, :cond_19

    :cond_14
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_6

    :cond_19
    return v0
.end method

.method public final toPathString$okhttp(Ljava/util/List;Ljava/lang/StringBuilder;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 660
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_f
    if-ge v1, v0, :cond_22

    const/16 v2, 0x2f

    .line 661
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 662
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_22
    return-void
.end method

.method public final toQueryNamesAndValues$okhttp(Ljava/lang/String;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 570
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    .line 572
    :goto_d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v1, v2, :cond_63

    .line 573
    move-object v8, p1

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/16 v3, 0x26

    const/4 v5, 0x0

    move-object v2, v8

    move v4, v1

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v2

    const/4 v9, -0x1

    if-ne v2, v9, :cond_28

    .line 574
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    :cond_28
    move v10, v2

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/16 v3, 0x3d

    const/4 v5, 0x0

    move-object v2, v8

    move v4, v1

    .line 576
    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v2

    .line 577
    const-string v3, "substring(...)"

    if-eq v2, v9, :cond_52

    if-le v2, v10, :cond_3b

    goto :goto_52

    .line 581
    :cond_3b
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    .line 582
    invoke-virtual {p1, v2, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 578
    :cond_52
    :goto_52
    invoke-virtual {p1, v1, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 579
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_60
    add-int/lit8 v1, v10, 0x1

    goto :goto_d

    :cond_63
    return-object v0
.end method

.method public final toQueryString$okhttp(Ljava/util/List;Ljava/lang/StringBuilder;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 174
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Lkotlin/ranges/IntProgression;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v1

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v2

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v0

    if-lez v0, :cond_2a

    if-le v1, v2, :cond_2e

    :cond_2a
    if-gez v0, :cond_54

    if-gt v2, v1, :cond_54

    .line 175
    :cond_2e
    :goto_2e
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    .line 176
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-lez v1, :cond_43

    const/16 v5, 0x26

    .line 177
    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 178
    :cond_43
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_50

    const/16 v3, 0x3d

    .line 180
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 181
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_50
    if-eq v1, v2, :cond_54

    add-int/2addr v1, v0

    goto :goto_2e

    :cond_54
    return-void
.end method
