package okhttp3.internal;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.core.JsonPointer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.internal.ProgressionUtilKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntProgression;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlin.text.Typography;
import okhttp3.HttpUrl;
import okio.Buffer;
import okio.Utf8;

/* JADX INFO: compiled from: -HttpUrlCommon.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000h\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0019\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010 \n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\"\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b-\n\u0002\u0010\u0002\n\u0002\b)\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010!\n\u0002\b\u0004\bÀ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u00104\u001a\u00020)2\u0006\u00105\u001a\u00020\u0004H\u0007J%\u00106\u001a\u00020)2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000¢\u0006\u0002\b:J%\u0010;\u001a\u00020)2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000¢\u0006\u0002\b<J%\u0010=\u001a\u00020)2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000¢\u0006\u0002\b>J\u0012\u0010?\u001a\u00020@*\u00020@2\u0006\u0010A\u001a\u00020\u0004J\u0012\u0010B\u001a\u00020@*\u00020@2\u0006\u0010C\u001a\u00020\u0004J\u001c\u0010D\u001a\u00020@*\u00020@2\u0006\u0010E\u001a\u00020\u00042\b\u0010F\u001a\u0004\u0018\u00010\u0004J\u0012\u0010G\u001a\u00020@*\u00020@2\u0006\u0010H\u001a\u00020\u0004J\u0012\u0010I\u001a\u00020@*\u00020@2\u0006\u0010J\u001a\u00020\u0004J\u001c\u0010I\u001a\u00020@*\u00020@2\u0006\u0010J\u001a\u00020\u00042\u0006\u0010K\u001a\u00020%H\u0002J\u001c\u0010L\u001a\u00020@*\u00020@2\u0006\u0010M\u001a\u00020\u00042\b\u0010N\u001a\u0004\u0018\u00010\u0004J\n\u0010O\u001a\u00020\u0015*\u00020@J\u0014\u0010\u0014\u001a\u00020@*\u00020@2\b\u0010P\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\u0018\u001a\u00020@*\u00020@2\u0006\u0010Q\u001a\u00020\u0004J\u0012\u0010\u001a\u001a\u00020@*\u00020@2\u0006\u0010R\u001a\u00020\u0004J\u0014\u0010 \u001a\u00020@*\u00020@2\b\u0010S\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\"\u001a\u00020@*\u00020@2\u0006\u0010T\u001a\u00020\u0004J\u0014\u0010U\u001a\u00020%*\u00020\u00152\b\u0010V\u001a\u0004\u0018\u00010\u0001J\u0014\u0010W\u001a\u00020@*\u00020@2\b\u0010X\u001a\u0004\u0018\u00010\u0004J\n\u0010Y\u001a\u00020)*\u00020\u0015J\u0012\u0010Z\u001a\u00020@*\u00020@2\u0006\u0010[\u001a\u00020\u0004J\n\u0010\\\u001a\u00020@*\u00020\u0015J\u0014\u0010\\\u001a\u0004\u0018\u00010@*\u00020\u00152\u0006\u0010]\u001a\u00020\u0004J#\u0010^\u001a\u00020@*\u00020@2\b\u0010_\u001a\u0004\u0018\u00010\u00152\u0006\u00107\u001a\u00020\u0004H\u0000¢\u0006\u0002\b`J\u0012\u0010a\u001a\u00020@*\u00020@2\u0006\u0010b\u001a\u00020\u0004J\u0012\u0010c\u001a\u00020@*\u00020@2\u0006\u0010d\u001a\u00020)J\u0014\u0010,\u001a\u00020@*\u00020@2\b\u0010e\u001a\u0004\u0018\u00010\u0004J\u0014\u0010f\u001a\u0004\u0018\u00010\u0004*\u00020\u00152\u0006\u0010M\u001a\u00020\u0004J\u0012\u0010g\u001a\u00020\u0004*\u00020\u00152\u0006\u0010h\u001a\u00020)J\u0014\u0010i\u001a\u0004\u0018\u00010\u0004*\u00020\u00152\u0006\u0010h\u001a\u00020)J\u001a\u0010j\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u001d*\u00020\u00152\u0006\u0010M\u001a\u00020\u0004J\u0011\u0010k\u001a\u00020\u0004*\u00020\u0015H\u0000¢\u0006\u0002\blJ\u0012\u0010m\u001a\u00020n*\u00020@2\u0006\u0010o\u001a\u00020\u0004J\u0012\u0010p\u001a\u00020@*\u00020@2\u0006\u0010E\u001a\u00020\u0004J\u0012\u0010q\u001a\u00020@*\u00020@2\u0006\u0010M\u001a\u00020\u0004J\u0012\u0010r\u001a\u00020@*\u00020@2\u0006\u0010h\u001a\u00020)J\u0014\u0010s\u001a\u0004\u0018\u00010\u0015*\u00020\u00152\u0006\u0010]\u001a\u00020\u0004J\u0012\u0010t\u001a\u00020@*\u00020@2\u0006\u00105\u001a\u00020\u0004J\u001a\u0010u\u001a\u00020@*\u00020@2\u0006\u0010h\u001a\u00020)2\u0006\u0010A\u001a\u00020\u0004J\u001c\u0010v\u001a\u00020@*\u00020@2\u0006\u0010E\u001a\u00020\u00042\b\u0010F\u001a\u0004\u0018\u00010\u0004J\u001a\u0010w\u001a\u00020@*\u00020@2\u0006\u0010h\u001a\u00020)2\u0006\u0010H\u001a\u00020\u0004J\u001c\u0010x\u001a\u00020@*\u00020@2\u0006\u0010M\u001a\u00020\u00042\b\u0010N\u001a\u0004\u0018\u00010\u0004J\u0011\u0010y\u001a\u00020\u0015*\u00020\u0004H\u0000¢\u0006\u0002\bzJ\u0013\u0010{\u001a\u0004\u0018\u00010\u0015*\u00020\u0004H\u0000¢\u0006\u0002\b|J\n\u0010}\u001a\u00020\u0004*\u00020\u0015J\u0011\u0010}\u001a\u00020\u0004*\u00020@H\u0000¢\u0006\u0002\b~J\u0013\u0010\u007f\u001a\u00020@*\u00020@2\u0007\u0010\u0080\u0001\u001a\u00020\u0004J\u0013\u0010\u0081\u0001\u001a\u00020)*\u00020@H\u0000¢\u0006\u0003\b\u0082\u0001J\u001b\u0010\u0083\u0001\u001a\u00020%*\u00020@2\u0006\u00107\u001a\u00020\u0004H\u0000¢\u0006\u0003\b\u0084\u0001J\u001b\u0010\u0085\u0001\u001a\u00020%*\u00020@2\u0006\u00107\u001a\u00020\u0004H\u0000¢\u0006\u0003\b\u0086\u0001J#\u0010\u0087\u0001\u001a\u00020%*\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000¢\u0006\u0003\b\u0088\u0001J2\u0010\u0089\u0001\u001a\u00020\u0004*\u00020\u00042\b\b\u0002\u00108\u001a\u00020)2\b\b\u0002\u00109\u001a\u00020)2\t\b\u0002\u0010\u008a\u0001\u001a\u00020%H\u0000¢\u0006\u0003\b\u008b\u0001J\u0013\u0010\u008c\u0001\u001a\u00020n*\u00020@H\u0000¢\u0006\u0003\b\u008d\u0001J<\u0010\u008e\u0001\u001a\u00020n*\u00020@2\u0006\u00107\u001a\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)2\u0007\u0010\u008f\u0001\u001a\u00020%2\u0006\u0010K\u001a\u00020%H\u0000¢\u0006\u0003\b\u0090\u0001J,\u0010\u0091\u0001\u001a\u00020n*\u00020@2\u0006\u00107\u001a\u00020\u00042\u0007\u0010\u0092\u0001\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000¢\u0006\u0003\b\u0093\u0001J#\u0010\u0094\u0001\u001a\u00020)*\u00020\u00042\u0006\u00108\u001a\u00020)2\u0006\u00109\u001a\u00020)H\u0000¢\u0006\u0003\b\u0095\u0001J(\u0010\u0096\u0001\u001a\u00020n*\b\u0012\u0004\u0012\u00020\u00040\u001d2\r\u0010\u0097\u0001\u001a\b0\u0098\u0001j\u0003`\u0099\u0001H\u0000¢\u0006\u0003\b\u009a\u0001J\u001c\u0010\u009b\u0001\u001a\u000b\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u009c\u0001*\u00020\u0004H\u0000¢\u0006\u0003\b\u009d\u0001J*\u0010\u009e\u0001\u001a\u00020n*\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u001d2\r\u0010\u0097\u0001\u001a\b0\u0098\u0001j\u0003`\u0099\u0001H\u0000¢\u0006\u0003\b\u009f\u0001R\u000e\u0010\u0003\u001a\u00020\u0004X\u0080T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0080T¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\bX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u0004X\u0080T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0080T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0080T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u0017\u0010\u0014\u001a\u0004\u0018\u00010\u0004*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b\u0016\u0010\u0017R\u0015\u0010\u0018\u001a\u00020\u0004*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u0017R\u0015\u0010\u001a\u001a\u00020\u0004*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u0017R\u001b\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00040\u001d*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b\u001e\u0010\u001fR\u0017\u0010 \u001a\u0004\u0018\u00010\u0004*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b!\u0010\u0017R\u0015\u0010\"\u001a\u00020\u0004*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b#\u0010\u0017R\u0015\u0010$\u001a\u00020%*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b&\u0010'R\u0015\u0010(\u001a\u00020)*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b*\u0010+R\u0017\u0010,\u001a\u0004\u0018\u00010\u0004*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b-\u0010\u0017R\u001b\u0010.\u001a\b\u0012\u0004\u0012\u00020\u00040/*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b0\u00101R\u0015\u00102\u001a\u00020)*\u00020\u00158F¢\u0006\u0006\u001a\u0004\b3\u0010+¨\u0006 \u0001"}, d2 = {"Lokhttp3/internal/CommonHttpUrl;", "", "()V", "FORM_ENCODE_SET", "", "FRAGMENT_ENCODE_SET", "FRAGMENT_ENCODE_SET_URI", "HEX_DIGITS", "", "getHEX_DIGITS$okhttp", "()[C", "INVALID_HOST", "PASSWORD_ENCODE_SET", "PATH_SEGMENT_ENCODE_SET", "PATH_SEGMENT_ENCODE_SET_URI", "QUERY_COMPONENT_ENCODE_SET", "QUERY_COMPONENT_ENCODE_SET_URI", "QUERY_COMPONENT_REENCODE_SET", "QUERY_ENCODE_SET", "USERNAME_ENCODE_SET", "commonEncodedFragment", "Lokhttp3/HttpUrl;", "getCommonEncodedFragment", "(Lokhttp3/HttpUrl;)Ljava/lang/String;", "commonEncodedPassword", "getCommonEncodedPassword", "commonEncodedPath", "getCommonEncodedPath", "commonEncodedPathSegments", "", "getCommonEncodedPathSegments", "(Lokhttp3/HttpUrl;)Ljava/util/List;", "commonEncodedQuery", "getCommonEncodedQuery", "commonEncodedUsername", "getCommonEncodedUsername", "commonIsHttps", "", "getCommonIsHttps", "(Lokhttp3/HttpUrl;)Z", "commonPathSize", "", "getCommonPathSize", "(Lokhttp3/HttpUrl;)I", "commonQuery", "getCommonQuery", "commonQueryParameterNames", "", "getCommonQueryParameterNames", "(Lokhttp3/HttpUrl;)Ljava/util/Set;", "commonQuerySize", "getCommonQuerySize", "commonDefaultPort", "scheme", "parsePort", "input", "pos", "limit", "parsePort$okhttp", "portColonOffset", "portColonOffset$okhttp", "schemeDelimiterOffset", "schemeDelimiterOffset$okhttp", "commonAddEncodedPathSegment", "Lokhttp3/HttpUrl$Builder;", "encodedPathSegment", "commonAddEncodedPathSegments", "encodedPathSegments", "commonAddEncodedQueryParameter", "encodedName", "encodedValue", "commonAddPathSegment", "pathSegment", "commonAddPathSegments", "pathSegments", "alreadyEncoded", "commonAddQueryParameter", "name", "value", "commonBuild", "encodedFragment", "encodedPassword", "encodedPath", "encodedQuery", "encodedUsername", "commonEquals", "other", "commonFragment", "fragment", "commonHashCode", "commonHost", "host", "commonNewBuilder", "link", "commonParse", "base", "commonParse$okhttp", "commonPassword", "password", "commonPort", "port", "query", "commonQueryParameter", "commonQueryParameterName", "index", "commonQueryParameterValue", "commonQueryParameterValues", "commonRedact", "commonRedact$okhttp", "commonRemoveAllCanonicalQueryParameters", "", "canonicalName", "commonRemoveAllEncodedQueryParameters", "commonRemoveAllQueryParameters", "commonRemovePathSegment", "commonResolve", "commonScheme", "commonSetEncodedPathSegment", "commonSetEncodedQueryParameter", "commonSetPathSegment", "commonSetQueryParameter", "commonToHttpUrl", "commonToHttpUrl$okhttp", "commonToHttpUrlOrNull", "commonToHttpUrlOrNull$okhttp", "commonToString", "commonToString$okhttp", "commonUsername", "username", "effectivePort", "effectivePort$okhttp", "isDot", "isDot$okhttp", "isDotDot", "isDotDot$okhttp", "isPercentEncoded", "isPercentEncoded$okhttp", "percentDecode", "plusIsSpace", "percentDecode$okhttp", "pop", "pop$okhttp", "push", "addTrailingSlash", "push$okhttp", "resolvePath", "startPos", "resolvePath$okhttp", "slashCount", "slashCount$okhttp", "toPathString", "out", "Ljava/lang/StringBuilder;", "Lkotlin/text/StringBuilder;", "toPathString$okhttp", "toQueryNamesAndValues", "", "toQueryNamesAndValues$okhttp", "toQueryString", "toQueryString$okhttp", "okhttp"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class CommonHttpUrl {
    public static final String FORM_ENCODE_SET = " !\"#$&'()+,/:;<=>?@[\\]^`{|}~";
    private static final String FRAGMENT_ENCODE_SET = "";
    public static final String FRAGMENT_ENCODE_SET_URI = " \"#<>\\^`{|}";
    public static final String INVALID_HOST = "Invalid URL host";
    private static final String PASSWORD_ENCODE_SET = " \"':;<=>@[]^`{}|/\\?#";
    private static final String PATH_SEGMENT_ENCODE_SET = " \"<>^`{}|/\\?#";
    public static final String PATH_SEGMENT_ENCODE_SET_URI = "[]";
    private static final String QUERY_COMPONENT_ENCODE_SET = " !\"#$&'(),/:;<=>?@[]\\^`{|}~";
    public static final String QUERY_COMPONENT_ENCODE_SET_URI = "\\^`{|}";
    private static final String QUERY_COMPONENT_REENCODE_SET = " \"'<>#&=";
    private static final String QUERY_ENCODE_SET = " \"'<>#";
    private static final String USERNAME_ENCODE_SET = " \"':;<=>@[]^`{}|/\\?#";
    public static final CommonHttpUrl INSTANCE = new CommonHttpUrl();
    private static final char[] HEX_DIGITS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    private CommonHttpUrl() {
    }

    public final char[] getHEX_DIGITS$okhttp() {
        return HEX_DIGITS;
    }

    public final boolean getCommonIsHttps(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        return Intrinsics.areEqual(httpUrl.scheme(), "https");
    }

    public final String getCommonEncodedUsername(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.username().length() == 0) {
            return "";
        }
        int length = httpUrl.scheme().length() + 3;
        String strSubstring = httpUrl.getUrl().substring(length, _UtilCommonKt.delimiterOffset(httpUrl.getUrl(), ":@", length, httpUrl.getUrl().length()));
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final String getCommonEncodedPassword(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.password().length() == 0) {
            return "";
        }
        String strSubstring = httpUrl.getUrl().substring(StringsKt.indexOf$default((CharSequence) httpUrl.getUrl(), ':', httpUrl.scheme().length() + 3, false, 4, (Object) null) + 1, StringsKt.indexOf$default((CharSequence) httpUrl.getUrl(), '@', 0, false, 6, (Object) null));
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final int getCommonPathSize(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        return httpUrl.pathSegments().size();
    }

    public final String getCommonEncodedPath(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) httpUrl.getUrl(), JsonPointer.SEPARATOR, httpUrl.scheme().length() + 3, false, 4, (Object) null);
        String strSubstring = httpUrl.getUrl().substring(iIndexOf$default, _UtilCommonKt.delimiterOffset(httpUrl.getUrl(), "?#", iIndexOf$default, httpUrl.getUrl().length()));
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final List<String> getCommonEncodedPathSegments(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) httpUrl.getUrl(), JsonPointer.SEPARATOR, httpUrl.scheme().length() + 3, false, 4, (Object) null);
        int iDelimiterOffset = _UtilCommonKt.delimiterOffset(httpUrl.getUrl(), "?#", iIndexOf$default, httpUrl.getUrl().length());
        ArrayList arrayList = new ArrayList();
        while (iIndexOf$default < iDelimiterOffset) {
            int i = iIndexOf$default + 1;
            int iDelimiterOffset2 = _UtilCommonKt.delimiterOffset(httpUrl.getUrl(), JsonPointer.SEPARATOR, i, iDelimiterOffset);
            String strSubstring = httpUrl.getUrl().substring(i, iDelimiterOffset2);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            arrayList.add(strSubstring);
            iIndexOf$default = iDelimiterOffset2;
        }
        return arrayList;
    }

    public final String getCommonEncodedQuery(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            return null;
        }
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) httpUrl.getUrl(), '?', 0, false, 6, (Object) null) + 1;
        String strSubstring = httpUrl.getUrl().substring(iIndexOf$default, _UtilCommonKt.delimiterOffset(httpUrl.getUrl(), '#', iIndexOf$default, httpUrl.getUrl().length()));
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final String getCommonQuery(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        toQueryString$okhttp(httpUrl.getQueryNamesAndValues$okhttp(), sb);
        return sb.toString();
    }

    public final int getCommonQuerySize(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.getQueryNamesAndValues$okhttp() != null) {
            return httpUrl.getQueryNamesAndValues$okhttp().size() / 2;
        }
        return 0;
    }

    public final String commonQueryParameter(HttpUrl httpUrl, String name) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            return null;
        }
        IntProgression intProgressionStep = RangesKt.step(RangesKt.until(0, httpUrl.getQueryNamesAndValues$okhttp().size()), 2);
        int first = intProgressionStep.getFirst();
        int last = intProgressionStep.getLast();
        int step = intProgressionStep.getStep();
        if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
            while (!Intrinsics.areEqual(name, httpUrl.getQueryNamesAndValues$okhttp().get(first))) {
                if (first != last) {
                    first += step;
                }
            }
            return httpUrl.getQueryNamesAndValues$okhttp().get(first + 1);
        }
        return null;
    }

    public final Set<String> getCommonQueryParameterNames(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            return SetsKt.emptySet();
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        IntProgression intProgressionStep = RangesKt.step(RangesKt.until(0, httpUrl.getQueryNamesAndValues$okhttp().size()), 2);
        int first = intProgressionStep.getFirst();
        int last = intProgressionStep.getLast();
        int step = intProgressionStep.getStep();
        if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
            while (true) {
                String str = httpUrl.getQueryNamesAndValues$okhttp().get(first);
                Intrinsics.checkNotNull(str);
                linkedHashSet.add(str);
                if (first == last) {
                    break;
                }
                first += step;
            }
        }
        return _UtilCommonKt.readOnly(linkedHashSet);
    }

    public final List<String> commonQueryParameterValues(HttpUrl httpUrl, String name) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        IntProgression intProgressionStep = RangesKt.step(RangesKt.until(0, httpUrl.getQueryNamesAndValues$okhttp().size()), 2);
        int first = intProgressionStep.getFirst();
        int last = intProgressionStep.getLast();
        int step = intProgressionStep.getStep();
        if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
            while (true) {
                if (Intrinsics.areEqual(name, httpUrl.getQueryNamesAndValues$okhttp().get(first))) {
                    arrayList.add(httpUrl.getQueryNamesAndValues$okhttp().get(first + 1));
                }
                if (first == last) {
                    break;
                }
                first += step;
            }
        }
        return _UtilCommonKt.readOnly(arrayList);
    }

    public final String commonQueryParameterName(HttpUrl httpUrl, int i) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            throw new IndexOutOfBoundsException();
        }
        String str = httpUrl.getQueryNamesAndValues$okhttp().get(i * 2);
        Intrinsics.checkNotNull(str);
        return str;
    }

    public final String commonQueryParameterValue(HttpUrl httpUrl, int i) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.getQueryNamesAndValues$okhttp() == null) {
            throw new IndexOutOfBoundsException();
        }
        return httpUrl.getQueryNamesAndValues$okhttp().get((i * 2) + 1);
    }

    public final String getCommonEncodedFragment(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        if (httpUrl.fragment() == null) {
            return null;
        }
        String strSubstring = httpUrl.getUrl().substring(StringsKt.indexOf$default((CharSequence) httpUrl.getUrl(), '#', 0, false, 6, (Object) null) + 1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final void toQueryString$okhttp(List<String> list, StringBuilder out) {
        Intrinsics.checkNotNullParameter(list, "<this>");
        Intrinsics.checkNotNullParameter(out, "out");
        IntProgression intProgressionStep = RangesKt.step(RangesKt.until(0, list.size()), 2);
        int first = intProgressionStep.getFirst();
        int last = intProgressionStep.getLast();
        int step = intProgressionStep.getStep();
        if ((step <= 0 || first > last) && (step >= 0 || last > first)) {
            return;
        }
        while (true) {
            String str = list.get(first);
            String str2 = list.get(first + 1);
            if (first > 0) {
                out.append(Typography.amp);
            }
            out.append(str);
            if (str2 != null) {
                out.append('=');
                out.append(str2);
            }
            if (first == last) {
                return;
            } else {
                first += step;
            }
        }
    }

    public final String commonRedact$okhttp(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        HttpUrl.Builder builderNewBuilder = httpUrl.newBuilder("/...");
        Intrinsics.checkNotNull(builderNewBuilder);
        return builderNewBuilder.username("").password("").build().toString();
    }

    public final HttpUrl commonResolve(HttpUrl httpUrl, String link) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        Intrinsics.checkNotNullParameter(link, "link");
        HttpUrl.Builder builderNewBuilder = httpUrl.newBuilder(link);
        if (builderNewBuilder != null) {
            return builderNewBuilder.build();
        }
        return null;
    }

    public final HttpUrl.Builder commonNewBuilder(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        HttpUrl.Builder builder = new HttpUrl.Builder();
        builder.setScheme$okhttp(httpUrl.scheme());
        builder.setEncodedUsername$okhttp(httpUrl.encodedUsername());
        builder.setEncodedPassword$okhttp(httpUrl.encodedPassword());
        builder.setHost$okhttp(httpUrl.host());
        builder.setPort$okhttp(httpUrl.port() != commonDefaultPort(httpUrl.scheme()) ? httpUrl.port() : -1);
        builder.getEncodedPathSegments$okhttp().clear();
        builder.getEncodedPathSegments$okhttp().addAll(httpUrl.encodedPathSegments());
        builder.encodedQuery(httpUrl.encodedQuery());
        builder.setEncodedFragment$okhttp(httpUrl.encodedFragment());
        return builder;
    }

    public final HttpUrl.Builder commonNewBuilder(HttpUrl httpUrl, String link) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        Intrinsics.checkNotNullParameter(link, "link");
        try {
            return new HttpUrl.Builder().parse$okhttp(httpUrl, link);
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }

    public final boolean commonEquals(HttpUrl httpUrl, Object obj) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        return (obj instanceof HttpUrl) && Intrinsics.areEqual(((HttpUrl) obj).getUrl(), httpUrl.getUrl());
    }

    public final int commonHashCode(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        return httpUrl.getUrl().hashCode();
    }

    public final String commonToString(HttpUrl httpUrl) {
        Intrinsics.checkNotNullParameter(httpUrl, "<this>");
        return httpUrl.getUrl();
    }

    @JvmStatic
    public static final int commonDefaultPort(String scheme) {
        Intrinsics.checkNotNullParameter(scheme, "scheme");
        if (Intrinsics.areEqual(scheme, "http")) {
            return 80;
        }
        return Intrinsics.areEqual(scheme, "https") ? 443 : -1;
    }

    public final HttpUrl.Builder commonScheme(HttpUrl.Builder builder, String scheme) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(scheme, "scheme");
        if (StringsKt.equals(scheme, "http", true)) {
            builder.setScheme$okhttp("http");
        } else if (StringsKt.equals(scheme, "https", true)) {
            builder.setScheme$okhttp("https");
        } else {
            throw new IllegalArgumentException("unexpected scheme: " + scheme);
        }
        return builder;
    }

    public final HttpUrl.Builder commonUsername(HttpUrl.Builder builder, String username) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(username, "username");
        builder.setEncodedUsername$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(username, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? username.length() : 0, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
        return builder;
    }

    public final HttpUrl.Builder commonEncodedUsername(HttpUrl.Builder builder, String encodedUsername) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedUsername, "encodedUsername");
        builder.setEncodedUsername$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(encodedUsername, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? encodedUsername.length() : 0, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
        return builder;
    }

    public final HttpUrl.Builder commonPassword(HttpUrl.Builder builder, String password) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(password, "password");
        builder.setEncodedPassword$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(password, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? password.length() : 0, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
        return builder;
    }

    public final HttpUrl.Builder commonEncodedPassword(HttpUrl.Builder builder, String encodedPassword) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedPassword, "encodedPassword");
        builder.setEncodedPassword$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(encodedPassword, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? encodedPassword.length() : 0, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
        return builder;
    }

    public final HttpUrl.Builder commonHost(HttpUrl.Builder builder, String host) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(host, "host");
        String canonicalHost = _HostnamesCommonKt.toCanonicalHost(percentDecode$okhttp$default(INSTANCE, host, 0, 0, false, 7, null));
        if (canonicalHost == null) {
            throw new IllegalArgumentException("unexpected host: " + host);
        }
        builder.setHost$okhttp(canonicalHost);
        return builder;
    }

    public static /* synthetic */ String percentDecode$okhttp$default(CommonHttpUrl commonHttpUrl, String str, int i, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = 0;
        }
        if ((i3 & 2) != 0) {
            i2 = str.length();
        }
        if ((i3 & 4) != 0) {
            z = false;
        }
        return commonHttpUrl.percentDecode$okhttp(str, i, i2, z);
    }

    public final String percentDecode$okhttp(String str, int i, int i2, boolean z) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        for (int i3 = i; i3 < i2; i3++) {
            char cCharAt = str.charAt(i3);
            if (cCharAt == '%' || (cCharAt == '+' && z)) {
                Buffer buffer = new Buffer();
                buffer.writeUtf8(str, i, i3);
                HttpUrlCommon.INSTANCE.writePercentDecoded$okhttp(buffer, str, i3, i2, z);
                return buffer.readUtf8();
            }
        }
        String strSubstring = str.substring(i, i2);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return strSubstring;
    }

    public final HttpUrl.Builder commonPort(HttpUrl.Builder builder, int i) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        if (1 > i || i >= 65536) {
            throw new IllegalArgumentException(("unexpected port: " + i).toString());
        }
        builder.setPort$okhttp(i);
        return builder;
    }

    public final HttpUrl.Builder commonAddPathSegment(HttpUrl.Builder builder, String pathSegment) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(pathSegment, "pathSegment");
        INSTANCE.push$okhttp(builder, pathSegment, 0, pathSegment.length(), false, false);
        return builder;
    }

    public final HttpUrl.Builder commonAddPathSegments(HttpUrl.Builder builder, String pathSegments) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(pathSegments, "pathSegments");
        return commonAddPathSegments(builder, pathSegments, false);
    }

    public final HttpUrl.Builder commonAddEncodedPathSegment(HttpUrl.Builder builder, String encodedPathSegment) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedPathSegment, "encodedPathSegment");
        INSTANCE.push$okhttp(builder, encodedPathSegment, 0, encodedPathSegment.length(), false, true);
        return builder;
    }

    public final HttpUrl.Builder commonAddEncodedPathSegments(HttpUrl.Builder builder, String encodedPathSegments) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedPathSegments, "encodedPathSegments");
        return commonAddPathSegments(builder, encodedPathSegments, true);
    }

    private final HttpUrl.Builder commonAddPathSegments(HttpUrl.Builder builder, String str, boolean z) {
        int i = 0;
        do {
            int iDelimiterOffset = _UtilCommonKt.delimiterOffset(str, "/\\", i, str.length());
            INSTANCE.push$okhttp(builder, str, i, iDelimiterOffset, iDelimiterOffset < str.length(), z);
            i = iDelimiterOffset + 1;
        } while (i <= str.length());
        return builder;
    }

    public final HttpUrl.Builder commonSetPathSegment(HttpUrl.Builder builder, int i, String pathSegment) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(pathSegment, "pathSegment");
        String strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(pathSegment, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? pathSegment.length() : 0, PATH_SEGMENT_ENCODE_SET, (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false);
        CommonHttpUrl commonHttpUrl = INSTANCE;
        if (commonHttpUrl.isDot$okhttp(builder, strCanonicalize$okhttp) || commonHttpUrl.isDotDot$okhttp(builder, strCanonicalize$okhttp)) {
            throw new IllegalArgumentException(("unexpected path segment: " + pathSegment).toString());
        }
        builder.getEncodedPathSegments$okhttp().set(i, strCanonicalize$okhttp);
        return builder;
    }

    public final HttpUrl.Builder commonSetEncodedPathSegment(HttpUrl.Builder builder, int i, String encodedPathSegment) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedPathSegment, "encodedPathSegment");
        String strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(encodedPathSegment, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? encodedPathSegment.length() : 0, PATH_SEGMENT_ENCODE_SET, (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false);
        builder.getEncodedPathSegments$okhttp().set(i, strCanonicalize$okhttp);
        CommonHttpUrl commonHttpUrl = INSTANCE;
        if (commonHttpUrl.isDot$okhttp(builder, strCanonicalize$okhttp) || commonHttpUrl.isDotDot$okhttp(builder, strCanonicalize$okhttp)) {
            throw new IllegalArgumentException(("unexpected path segment: " + encodedPathSegment).toString());
        }
        return builder;
    }

    public final HttpUrl.Builder commonRemovePathSegment(HttpUrl.Builder builder, int i) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.getEncodedPathSegments$okhttp().remove(i);
        if (builder.getEncodedPathSegments$okhttp().isEmpty()) {
            builder.getEncodedPathSegments$okhttp().add("");
        }
        return builder;
    }

    public final HttpUrl.Builder commonEncodedPath(HttpUrl.Builder builder, String encodedPath) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedPath, "encodedPath");
        if (!StringsKt.startsWith$default(encodedPath, "/", false, 2, (Object) null)) {
            throw new IllegalArgumentException(("unexpected encodedPath: " + encodedPath).toString());
        }
        INSTANCE.resolvePath$okhttp(builder, encodedPath, 0, encodedPath.length());
        return builder;
    }

    public final HttpUrl.Builder commonQuery(HttpUrl.Builder builder, String str) {
        String strCanonicalize$okhttp;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setEncodedQueryNamesAndValues$okhttp((str == null || (strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(str, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? str.length() : 0, QUERY_ENCODE_SET, (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false)) == null) ? null : INSTANCE.toQueryNamesAndValues$okhttp(strCanonicalize$okhttp));
        return builder;
    }

    public final HttpUrl.Builder commonEncodedQuery(HttpUrl.Builder builder, String str) {
        String strCanonicalize$okhttp;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        builder.setEncodedQueryNamesAndValues$okhttp((str == null || (strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(str, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? str.length() : 0, QUERY_ENCODE_SET, (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false)) == null) ? null : INSTANCE.toQueryNamesAndValues$okhttp(strCanonicalize$okhttp));
        return builder;
    }

    public final HttpUrl.Builder commonAddQueryParameter(HttpUrl.Builder builder, String name, String str) {
        String strCanonicalize$okhttp;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        if (builder.getEncodedQueryNamesAndValues$okhttp() == null) {
            builder.setEncodedQueryNamesAndValues$okhttp(new ArrayList());
        }
        List<String> encodedQueryNamesAndValues$okhttp = builder.getEncodedQueryNamesAndValues$okhttp();
        Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp);
        encodedQueryNamesAndValues$okhttp.add(HttpUrlCommon.INSTANCE.canonicalize$okhttp(name, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? name.length() : 0, QUERY_COMPONENT_ENCODE_SET, (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false));
        List<String> encodedQueryNamesAndValues$okhttp2 = builder.getEncodedQueryNamesAndValues$okhttp();
        Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp2);
        if (str != null) {
            strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(str, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? str.length() : 0, QUERY_COMPONENT_ENCODE_SET, (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false);
        } else {
            strCanonicalize$okhttp = null;
        }
        encodedQueryNamesAndValues$okhttp2.add(strCanonicalize$okhttp);
        return builder;
    }

    public final HttpUrl.Builder commonAddEncodedQueryParameter(HttpUrl.Builder builder, String encodedName, String str) {
        String strCanonicalize$okhttp;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedName, "encodedName");
        if (builder.getEncodedQueryNamesAndValues$okhttp() == null) {
            builder.setEncodedQueryNamesAndValues$okhttp(new ArrayList());
        }
        List<String> encodedQueryNamesAndValues$okhttp = builder.getEncodedQueryNamesAndValues$okhttp();
        Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp);
        encodedQueryNamesAndValues$okhttp.add(HttpUrlCommon.INSTANCE.canonicalize$okhttp(encodedName, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? encodedName.length() : 0, QUERY_COMPONENT_REENCODE_SET, (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false));
        List<String> encodedQueryNamesAndValues$okhttp2 = builder.getEncodedQueryNamesAndValues$okhttp();
        Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp2);
        if (str != null) {
            strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(str, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? str.length() : 0, QUERY_COMPONENT_REENCODE_SET, (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false);
        } else {
            strCanonicalize$okhttp = null;
        }
        encodedQueryNamesAndValues$okhttp2.add(strCanonicalize$okhttp);
        return builder;
    }

    public final HttpUrl.Builder commonSetQueryParameter(HttpUrl.Builder builder, String name, String str) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        builder.removeAllQueryParameters(name);
        builder.addQueryParameter(name, str);
        return builder;
    }

    public final HttpUrl.Builder commonSetEncodedQueryParameter(HttpUrl.Builder builder, String encodedName, String str) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedName, "encodedName");
        builder.removeAllEncodedQueryParameters(encodedName);
        builder.addEncodedQueryParameter(encodedName, str);
        return builder;
    }

    public final HttpUrl.Builder commonRemoveAllQueryParameters(HttpUrl.Builder builder, String name) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        if (builder.getEncodedQueryNamesAndValues$okhttp() == null) {
            return builder;
        }
        INSTANCE.commonRemoveAllCanonicalQueryParameters(builder, HttpUrlCommon.INSTANCE.canonicalize$okhttp(name, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? name.length() : 0, QUERY_COMPONENT_ENCODE_SET, (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false));
        return builder;
    }

    public final HttpUrl.Builder commonRemoveAllEncodedQueryParameters(HttpUrl.Builder builder, String encodedName) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(encodedName, "encodedName");
        if (builder.getEncodedQueryNamesAndValues$okhttp() == null) {
            return builder;
        }
        INSTANCE.commonRemoveAllCanonicalQueryParameters(builder, HttpUrlCommon.INSTANCE.canonicalize$okhttp(encodedName, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? encodedName.length() : 0, QUERY_COMPONENT_REENCODE_SET, (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false));
        return builder;
    }

    public final void commonRemoveAllCanonicalQueryParameters(HttpUrl.Builder builder, String canonicalName) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(canonicalName, "canonicalName");
        List<String> encodedQueryNamesAndValues$okhttp = builder.getEncodedQueryNamesAndValues$okhttp();
        Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp);
        int size = encodedQueryNamesAndValues$okhttp.size() - 2;
        int progressionLastElement = ProgressionUtilKt.getProgressionLastElement(size, 0, -2);
        if (progressionLastElement > size) {
            return;
        }
        while (true) {
            List<String> encodedQueryNamesAndValues$okhttp2 = builder.getEncodedQueryNamesAndValues$okhttp();
            Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp2);
            if (Intrinsics.areEqual(canonicalName, encodedQueryNamesAndValues$okhttp2.get(size))) {
                List<String> encodedQueryNamesAndValues$okhttp3 = builder.getEncodedQueryNamesAndValues$okhttp();
                Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp3);
                encodedQueryNamesAndValues$okhttp3.remove(size + 1);
                List<String> encodedQueryNamesAndValues$okhttp4 = builder.getEncodedQueryNamesAndValues$okhttp();
                Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp4);
                encodedQueryNamesAndValues$okhttp4.remove(size);
                List<String> encodedQueryNamesAndValues$okhttp5 = builder.getEncodedQueryNamesAndValues$okhttp();
                Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp5);
                if (encodedQueryNamesAndValues$okhttp5.isEmpty()) {
                    builder.setEncodedQueryNamesAndValues$okhttp(null);
                    return;
                }
            }
            if (size == progressionLastElement) {
                return;
            } else {
                size -= 2;
            }
        }
    }

    public final HttpUrl.Builder commonFragment(HttpUrl.Builder builder, String str) {
        String strCanonicalize$okhttp;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        if (str != null) {
            strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(str, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? str.length() : 0, "", (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : true);
        } else {
            strCanonicalize$okhttp = null;
        }
        builder.setEncodedFragment$okhttp(strCanonicalize$okhttp);
        return builder;
    }

    public final HttpUrl.Builder commonEncodedFragment(HttpUrl.Builder builder, String str) {
        String strCanonicalize$okhttp;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        if (str != null) {
            strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(str, (99 & 1) != 0 ? 0 : 0, (99 & 2) != 0 ? str.length() : 0, "", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : true);
        } else {
            strCanonicalize$okhttp = null;
        }
        builder.setEncodedFragment$okhttp(strCanonicalize$okhttp);
        return builder;
    }

    public final void push$okhttp(HttpUrl.Builder builder, String input, int i, int i2, boolean z, boolean z2) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(input, "input");
        String strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : i, (99 & 2) != 0 ? input.length() : i2, PATH_SEGMENT_ENCODE_SET, (99 & 8) != 0 ? false : z2, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false);
        if (isDot$okhttp(builder, strCanonicalize$okhttp)) {
            return;
        }
        if (isDotDot$okhttp(builder, strCanonicalize$okhttp)) {
            pop$okhttp(builder);
            return;
        }
        if (builder.getEncodedPathSegments$okhttp().get(builder.getEncodedPathSegments$okhttp().size() - 1).length() == 0) {
            builder.getEncodedPathSegments$okhttp().set(builder.getEncodedPathSegments$okhttp().size() - 1, strCanonicalize$okhttp);
        } else {
            builder.getEncodedPathSegments$okhttp().add(strCanonicalize$okhttp);
        }
        if (z) {
            builder.getEncodedPathSegments$okhttp().add("");
        }
    }

    public final boolean isDot$okhttp(HttpUrl.Builder builder, String input) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(input, "input");
        return Intrinsics.areEqual(input, ".") || StringsKt.equals(input, "%2e", true);
    }

    public final boolean isDotDot$okhttp(HttpUrl.Builder builder, String input) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(input, "input");
        return Intrinsics.areEqual(input, "..") || StringsKt.equals(input, "%2e.", true) || StringsKt.equals(input, ".%2e", true) || StringsKt.equals(input, "%2e%2e", true);
    }

    public final void pop$okhttp(HttpUrl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        if (builder.getEncodedPathSegments$okhttp().remove(builder.getEncodedPathSegments$okhttp().size() - 1).length() == 0 && (!builder.getEncodedPathSegments$okhttp().isEmpty())) {
            builder.getEncodedPathSegments$okhttp().set(builder.getEncodedPathSegments$okhttp().size() - 1, "");
        } else {
            builder.getEncodedPathSegments$okhttp().add("");
        }
    }

    public final void resolvePath$okhttp(HttpUrl.Builder builder, String input, int i, int i2) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(input, "input");
        if (i == i2) {
            return;
        }
        char cCharAt = input.charAt(i);
        if (cCharAt != '/' && cCharAt != '\\') {
            builder.getEncodedPathSegments$okhttp().set(builder.getEncodedPathSegments$okhttp().size() - 1, "");
        } else {
            builder.getEncodedPathSegments$okhttp().clear();
            builder.getEncodedPathSegments$okhttp().add("");
            i++;
        }
        while (true) {
            int i3 = i;
            while (i3 < i2) {
                i = _UtilCommonKt.delimiterOffset(input, "/\\", i3, i2);
                boolean z = i < i2;
                push$okhttp(builder, input, i3, i, z, true);
                if (z) {
                    i3 = i + 1;
                }
            }
            return;
        }
    }

    public final List<String> toQueryNamesAndValues$okhttp(String str) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (i <= str.length()) {
            String str2 = str;
            int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str2, Typography.amp, i, false, 4, (Object) null);
            if (iIndexOf$default == -1) {
                iIndexOf$default = str.length();
            }
            int i2 = iIndexOf$default;
            int iIndexOf$default2 = StringsKt.indexOf$default((CharSequence) str2, '=', i, false, 4, (Object) null);
            if (iIndexOf$default2 == -1 || iIndexOf$default2 > i2) {
                String strSubstring = str.substring(i, i2);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                arrayList.add(strSubstring);
                arrayList.add(null);
            } else {
                String strSubstring2 = str.substring(i, iIndexOf$default2);
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                arrayList.add(strSubstring2);
                String strSubstring3 = str.substring(iIndexOf$default2 + 1, i2);
                Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                arrayList.add(strSubstring3);
            }
            i = i2 + 1;
        }
        return arrayList;
    }

    public final HttpUrl commonBuild(HttpUrl.Builder builder) {
        ArrayList arrayList;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        String scheme = builder.getScheme();
        if (scheme == null) {
            throw new IllegalStateException("scheme == null");
        }
        String strPercentDecode$okhttp$default = percentDecode$okhttp$default(this, builder.getEncodedUsername(), 0, 0, false, 7, null);
        String strPercentDecode$okhttp$default2 = percentDecode$okhttp$default(this, builder.getEncodedPassword(), 0, 0, false, 7, null);
        String host = builder.getHost();
        if (host == null) {
            throw new IllegalStateException("host == null");
        }
        int iEffectivePort$okhttp = effectivePort$okhttp(builder);
        List<String> encodedPathSegments$okhttp = builder.getEncodedPathSegments$okhttp();
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(encodedPathSegments$okhttp, 10));
        Iterator<T> it = encodedPathSegments$okhttp.iterator();
        while (it.hasNext()) {
            arrayList2.add(percentDecode$okhttp$default(INSTANCE, (String) it.next(), 0, 0, false, 7, null));
        }
        ArrayList arrayList3 = arrayList2;
        List<String> encodedQueryNamesAndValues$okhttp = builder.getEncodedQueryNamesAndValues$okhttp();
        if (encodedQueryNamesAndValues$okhttp != null) {
            List<String> list = encodedQueryNamesAndValues$okhttp;
            ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (String str : list) {
                arrayList4.add(str != null ? percentDecode$okhttp$default(INSTANCE, str, 0, 0, true, 3, null) : null);
            }
            arrayList = arrayList4;
        } else {
            arrayList = null;
        }
        String encodedFragment = builder.getEncodedFragment();
        return new HttpUrl(scheme, strPercentDecode$okhttp$default, strPercentDecode$okhttp$default2, host, iEffectivePort$okhttp, arrayList3, arrayList, encodedFragment != null ? percentDecode$okhttp$default(this, encodedFragment, 0, 0, false, 7, null) : null, builder.toString());
    }

    public final int effectivePort$okhttp(HttpUrl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        if (builder.getPort() != -1) {
            return builder.getPort();
        }
        HttpUrl.Companion companion = HttpUrl.INSTANCE;
        String scheme = builder.getScheme();
        Intrinsics.checkNotNull(scheme);
        return companion.defaultPort(scheme);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00b8  */
    public final String commonToString$okhttp(HttpUrl.Builder builder) {
        Intrinsics.checkNotNullParameter(builder, "<this>");
        StringBuilder sb = new StringBuilder();
        if (builder.getScheme() != null) {
            sb.append(builder.getScheme());
            sb.append("://");
        } else {
            sb.append("//");
        }
        if (builder.getEncodedUsername().length() > 0 || builder.getEncodedPassword().length() > 0) {
            sb.append(builder.getEncodedUsername());
            if (builder.getEncodedPassword().length() > 0) {
                sb.append(':');
                sb.append(builder.getEncodedPassword());
            }
            sb.append('@');
        }
        if (builder.getHost() != null) {
            String host = builder.getHost();
            Intrinsics.checkNotNull(host);
            if (StringsKt.contains$default((CharSequence) host, ':', false, 2, (Object) null)) {
                sb.append('[');
                sb.append(builder.getHost());
                sb.append(']');
            } else {
                sb.append(builder.getHost());
            }
        }
        if (builder.getPort() != -1 || builder.getScheme() != null) {
            int iEffectivePort$okhttp = INSTANCE.effectivePort$okhttp(builder);
            if (builder.getScheme() != null) {
                HttpUrl.Companion companion = HttpUrl.INSTANCE;
                String scheme = builder.getScheme();
                Intrinsics.checkNotNull(scheme);
                if (iEffectivePort$okhttp != companion.defaultPort(scheme)) {
                    sb.append(':');
                    sb.append(iEffectivePort$okhttp);
                }
            } else {
                sb.append(':');
                sb.append(iEffectivePort$okhttp);
            }
        }
        CommonHttpUrl commonHttpUrl = INSTANCE;
        commonHttpUrl.toPathString$okhttp(builder.getEncodedPathSegments$okhttp(), sb);
        if (builder.getEncodedQueryNamesAndValues$okhttp() != null) {
            sb.append('?');
            List<String> encodedQueryNamesAndValues$okhttp = builder.getEncodedQueryNamesAndValues$okhttp();
            Intrinsics.checkNotNull(encodedQueryNamesAndValues$okhttp);
            commonHttpUrl.toQueryString$okhttp(encodedQueryNamesAndValues$okhttp, sb);
        }
        if (builder.getEncodedFragment() != null) {
            sb.append('#');
            sb.append(builder.getEncodedFragment());
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    public final void toPathString$okhttp(List<String> list, StringBuilder out) {
        Intrinsics.checkNotNullParameter(list, "<this>");
        Intrinsics.checkNotNullParameter(out, "out");
        int size = list.size();
        for (int i = 0; i < size; i++) {
            out.append(JsonPointer.SEPARATOR);
            out.append(list.get(i));
        }
    }

    public final HttpUrl.Builder commonParse$okhttp(HttpUrl.Builder builder, HttpUrl httpUrl, String input) {
        int iDelimiterOffset;
        int i;
        String str;
        String str2;
        boolean z;
        boolean z2;
        char c;
        Intrinsics.checkNotNullParameter(builder, "<this>");
        Intrinsics.checkNotNullParameter(input, "input");
        boolean z3 = false;
        int iIndexOfFirstNonAsciiWhitespace$default = _UtilCommonKt.indexOfFirstNonAsciiWhitespace$default(input, 0, 0, 3, null);
        int iIndexOfLastNonAsciiWhitespace$default = _UtilCommonKt.indexOfLastNonAsciiWhitespace$default(input, iIndexOfFirstNonAsciiWhitespace$default, 0, 2, null);
        int iSchemeDelimiterOffset$okhttp = schemeDelimiterOffset$okhttp(input, iIndexOfFirstNonAsciiWhitespace$default, iIndexOfLastNonAsciiWhitespace$default);
        boolean z4 = true;
        byte b = -1;
        if (iSchemeDelimiterOffset$okhttp != -1) {
            if (StringsKt.startsWith(input, "https:", iIndexOfFirstNonAsciiWhitespace$default, true)) {
                builder.setScheme$okhttp("https");
                iIndexOfFirstNonAsciiWhitespace$default += 6;
            } else if (StringsKt.startsWith(input, "http:", iIndexOfFirstNonAsciiWhitespace$default, true)) {
                builder.setScheme$okhttp("http");
                iIndexOfFirstNonAsciiWhitespace$default += 5;
            } else {
                StringBuilder sb = new StringBuilder("Expected URL scheme 'http' or 'https' but was '");
                String strSubstring = input.substring(0, iSchemeDelimiterOffset$okhttp);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                throw new IllegalArgumentException(sb.append(strSubstring).append('\'').toString());
            }
        } else if (httpUrl != null) {
            builder.setScheme$okhttp(httpUrl.scheme());
        } else {
            throw new IllegalArgumentException("Expected URL scheme 'http' or 'https' but no scheme was found for " + (input.length() > 6 ? StringsKt.take(input, 6) + "..." : input));
        }
        int iSlashCount$okhttp = slashCount$okhttp(input, iIndexOfFirstNonAsciiWhitespace$default, iIndexOfLastNonAsciiWhitespace$default);
        byte b2 = Utf8.REPLACEMENT_BYTE;
        byte b3 = 35;
        if (iSlashCount$okhttp >= 2 || httpUrl == null || !Intrinsics.areEqual(httpUrl.scheme(), builder.getScheme())) {
            int i2 = iIndexOfFirstNonAsciiWhitespace$default + iSlashCount$okhttp;
            boolean z5 = false;
            while (true) {
                iDelimiterOffset = _UtilCommonKt.delimiterOffset(input, "@/\\?#", i2, iIndexOfLastNonAsciiWhitespace$default);
                byte bCharAt = iDelimiterOffset != iIndexOfLastNonAsciiWhitespace$default ? input.charAt(iDelimiterOffset) : b;
                if (bCharAt == b || bCharAt == b3 || bCharAt == 47 || bCharAt == 92 || bCharAt == b2) {
                    break;
                }
                if (bCharAt == 64) {
                    if (z3) {
                        z = z4;
                        builder.setEncodedPassword$okhttp(builder.getEncodedPassword() + "%40" + HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : i2, (99 & 2) != 0 ? input.length() : iDelimiterOffset, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
                    } else {
                        int iDelimiterOffset2 = _UtilCommonKt.delimiterOffset(input, ':', i2, iDelimiterOffset);
                        z = z4;
                        String strCanonicalize$okhttp = HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : i2, (99 & 2) != 0 ? input.length() : iDelimiterOffset2, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false);
                        if (z5) {
                            strCanonicalize$okhttp = builder.getEncodedUsername() + "%40" + strCanonicalize$okhttp;
                        }
                        builder.setEncodedUsername$okhttp(strCanonicalize$okhttp);
                        if (iDelimiterOffset2 != iDelimiterOffset) {
                            builder.setEncodedPassword$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : iDelimiterOffset2 + 1, (99 & 2) != 0 ? input.length() : iDelimiterOffset, " \"':;<=>@[]^`{}|/\\?#", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
                            z2 = z;
                        } else {
                            z2 = z3;
                        }
                        z3 = z2;
                        z5 = z;
                    }
                    i2 = iDelimiterOffset + 1;
                    z4 = z;
                    b3 = 35;
                    b2 = Utf8.REPLACEMENT_BYTE;
                    b = -1;
                }
            }
            int iPortColonOffset$okhttp = portColonOffset$okhttp(input, i2, iDelimiterOffset);
            int i3 = iPortColonOffset$okhttp + 1;
            if (i3 >= iDelimiterOffset) {
                i = iDelimiterOffset;
                str = "substring(...)";
                str2 = input;
                builder.setHost$okhttp(_HostnamesCommonKt.toCanonicalHost(percentDecode$okhttp$default(this, input, i2, iPortColonOffset$okhttp, false, 4, null)));
                HttpUrl.Companion companion = HttpUrl.INSTANCE;
                String scheme = builder.getScheme();
                Intrinsics.checkNotNull(scheme);
                builder.setPort$okhttp(companion.defaultPort(scheme));
            } else {
                i = iDelimiterOffset;
                str2 = input;
                builder.setHost$okhttp(_HostnamesCommonKt.toCanonicalHost(percentDecode$okhttp$default(this, input, i2, iPortColonOffset$okhttp, false, 4, null)));
                builder.setPort$okhttp(parsePort$okhttp(str2, i3, i));
                if (builder.getPort() != -1) {
                    str = "substring(...)";
                } else {
                    StringBuilder sb2 = new StringBuilder("Invalid URL port: \"");
                    String strSubstring2 = str2.substring(i3, i);
                    Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                    throw new IllegalArgumentException(sb2.append(strSubstring2).append('\"').toString().toString());
                }
            }
            if (builder.getHost() == null) {
                StringBuilder sb3 = new StringBuilder("Invalid URL host: \"");
                String strSubstring3 = str2.substring(i2, iPortColonOffset$okhttp);
                Intrinsics.checkNotNullExpressionValue(strSubstring3, str);
                throw new IllegalArgumentException(sb3.append(strSubstring3).append('\"').toString().toString());
            }
            iIndexOfFirstNonAsciiWhitespace$default = i;
        } else {
            builder.setEncodedUsername$okhttp(httpUrl.encodedUsername());
            builder.setEncodedPassword$okhttp(httpUrl.encodedPassword());
            builder.setHost$okhttp(httpUrl.host());
            builder.setPort$okhttp(httpUrl.port());
            builder.getEncodedPathSegments$okhttp().clear();
            builder.getEncodedPathSegments$okhttp().addAll(httpUrl.encodedPathSegments());
            if (iIndexOfFirstNonAsciiWhitespace$default == iIndexOfLastNonAsciiWhitespace$default || input.charAt(iIndexOfFirstNonAsciiWhitespace$default) == '#') {
                builder.encodedQuery(httpUrl.encodedQuery());
            }
            str2 = input;
            iIndexOfLastNonAsciiWhitespace$default = iIndexOfLastNonAsciiWhitespace$default;
        }
        int iDelimiterOffset3 = _UtilCommonKt.delimiterOffset(str2, "?#", iIndexOfFirstNonAsciiWhitespace$default, iIndexOfLastNonAsciiWhitespace$default);
        resolvePath$okhttp(builder, str2, iIndexOfFirstNonAsciiWhitespace$default, iDelimiterOffset3);
        if (iDelimiterOffset3 >= iIndexOfLastNonAsciiWhitespace$default || str2.charAt(iDelimiterOffset3) != '?') {
            c = '#';
        } else {
            c = '#';
            int iDelimiterOffset4 = _UtilCommonKt.delimiterOffset(str2, '#', iDelimiterOffset3, iIndexOfLastNonAsciiWhitespace$default);
            builder.setEncodedQueryNamesAndValues$okhttp(toQueryNamesAndValues$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : iDelimiterOffset3 + 1, (99 & 2) != 0 ? input.length() : iDelimiterOffset4, QUERY_ENCODE_SET, (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : true, (99 & 64) != 0 ? false : false)));
            iDelimiterOffset3 = iDelimiterOffset4;
        }
        if (iDelimiterOffset3 < iIndexOfLastNonAsciiWhitespace$default && str2.charAt(iDelimiterOffset3) == c) {
            builder.setEncodedFragment$okhttp(HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : iDelimiterOffset3 + 1, (99 & 2) != 0 ? input.length() : iIndexOfLastNonAsciiWhitespace$default, "", (99 & 8) != 0 ? false : true, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : true));
        }
        return builder;
    }

    public final int schemeDelimiterOffset$okhttp(String input, int pos, int limit) {
        Intrinsics.checkNotNullParameter(input, "input");
        if (limit - pos < 2) {
            return -1;
        }
        char cCharAt = input.charAt(pos);
        if ((Intrinsics.compare((int) cCharAt, 97) < 0 || Intrinsics.compare((int) cCharAt, 122) > 0) && (Intrinsics.compare((int) cCharAt, 65) < 0 || Intrinsics.compare((int) cCharAt, 90) > 0)) {
            return -1;
        }
        while (true) {
            pos++;
            if (pos >= limit) {
                return -1;
            }
            char cCharAt2 = input.charAt(pos);
            if ('a' > cCharAt2 || cCharAt2 >= '{') {
                if ('A' > cCharAt2 || cCharAt2 >= '[') {
                    if ('0' > cCharAt2 || cCharAt2 >= ':') {
                        if (cCharAt2 != '+' && cCharAt2 != '-' && cCharAt2 != '.') {
                            if (cCharAt2 == ':') {
                                return pos;
                            }
                            return -1;
                        }
                    }
                }
            }
        }
    }

    public final int slashCount$okhttp(String str, int i, int i2) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        int i3 = 0;
        while (i < i2) {
            char cCharAt = str.charAt(i);
            if (cCharAt != '\\' && cCharAt != '/') {
                break;
            }
            i3++;
            i++;
        }
        return i3;
    }

    public final int portColonOffset$okhttp(String input, int pos, int limit) {
        Intrinsics.checkNotNullParameter(input, "input");
        while (pos < limit) {
            char cCharAt = input.charAt(pos);
            if (cCharAt == '[') {
                do {
                    pos++;
                    if (pos >= limit) {
                        break;
                    }
                } while (input.charAt(pos) != ']');
            } else if (cCharAt == ':') {
                return pos;
            }
            pos++;
        }
        return limit;
    }

    public final int parsePort$okhttp(String input, int pos, int limit) {
        Intrinsics.checkNotNullParameter(input, "input");
        try {
            int i = Integer.parseInt(HttpUrlCommon.INSTANCE.canonicalize$okhttp(input, (99 & 1) != 0 ? 0 : pos, (99 & 2) != 0 ? input.length() : limit, "", (99 & 8) != 0 ? false : false, (99 & 16) != 0 ? false : false, (99 & 32) != 0 ? false : false, (99 & 64) != 0 ? false : false));
            if (1 > i || i >= 65536) {
                return -1;
            }
            return i;
        } catch (NumberFormatException unused) {
            return -1;
        }
    }

    public final boolean isPercentEncoded$okhttp(String str, int i, int i2) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        int i3 = i + 2;
        return i3 < i2 && str.charAt(i) == '%' && _UtilCommonKt.parseHexDigit(str.charAt(i + 1)) != -1 && _UtilCommonKt.parseHexDigit(str.charAt(i3)) != -1;
    }

    public final HttpUrl commonToHttpUrl$okhttp(String str) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        return new HttpUrl.Builder().parse$okhttp(null, str).build();
    }

    public final HttpUrl commonToHttpUrlOrNull$okhttp(String str) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        try {
            return commonToHttpUrl$okhttp(str);
        } catch (IllegalArgumentException unused) {
            return null;
        }
    }
}
