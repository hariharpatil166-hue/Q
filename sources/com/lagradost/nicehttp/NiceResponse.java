package com.lagradost.nicehttp;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.io.IOException;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Reflection;
import kotlin.text.StringsKt;
import okhttp3.Headers;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okhttp3.internal._UtilCommonKt;
import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;

/* JADX INFO: compiled from: NiceResponse.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\t\n\u0002\b\u0010\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0002\u0010\u0006J\u001a\u00103\u001a\u0002H4\"\n\b\u0000\u00104\u0018\u0001*\u00020\u0001H\u0086\b¢\u0006\u0002\u00105J\u001c\u00106\u001a\u0004\u0018\u0001H4\"\n\b\u0000\u00104\u0018\u0001*\u00020\u0001H\u0086\b¢\u0006\u0002\u00105J\b\u00107\u001a\u00020\u0013H\u0016R\u001b\u0010\u0007\u001a\u00020\b8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u000b\u0010\f\u001a\u0004\b\t\u0010\nR\u0011\u0010\r\u001a\u00020\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R'\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00130\u00128FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0016\u0010\f\u001a\u0004\b\u0014\u0010\u0015R\u001b\u0010\u0017\u001a\u00020\u00188FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u001b\u0010\f\u001a\u0004\b\u0019\u0010\u001aR\u0011\u0010\u001c\u001a\u00020\u001d¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u0011\u0010 \u001a\u00020!¢\u0006\b\n\u0000\u001a\u0004\b \u0010\"R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b#\u0010$R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b%\u0010&R\u001d\u0010'\u001a\u0004\u0018\u00010(8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b+\u0010\f\u001a\u0004\b)\u0010*R\u001b\u0010,\u001a\u00020\u00138FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b/\u0010\f\u001a\u0004\b-\u0010.R\u001b\u00100\u001a\u00020\u00138FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b2\u0010\f\u001a\u0004\b1\u0010.¨\u00068"}, d2 = {"Lcom/lagradost/nicehttp/NiceResponse;", "", "okhttpResponse", "Lokhttp3/Response;", "parser", "Lcom/lagradost/nicehttp/ResponseParser;", "(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V", "body", "Lokhttp3/ResponseBody;", "getBody", "()Lokhttp3/ResponseBody;", "body$delegate", "Lkotlin/Lazy;", "code", "", "getCode", "()I", "cookies", "", "", "getCookies", "()Ljava/util/Map;", "cookies$delegate", "document", "Lorg/jsoup/nodes/Document;", "getDocument", "()Lorg/jsoup/nodes/Document;", "document$delegate", "headers", "Lokhttp3/Headers;", "getHeaders", "()Lokhttp3/Headers;", "isSuccessful", "", "()Z", "getOkhttpResponse", "()Lokhttp3/Response;", "getParser", "()Lcom/lagradost/nicehttp/ResponseParser;", "size", "", "getSize", "()Ljava/lang/Long;", "size$delegate", "text", "getText", "()Ljava/lang/String;", "text$delegate", "url", "getUrl", "url$delegate", "parsed", "T", "()Ljava/lang/Object;", "parsedSafe", "toString", "library"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NiceResponse {

    /* JADX INFO: renamed from: body$delegate, reason: from kotlin metadata */
    private final Lazy body;
    private final int code;

    /* JADX INFO: renamed from: cookies$delegate, reason: from kotlin metadata */
    private final Lazy cookies;

    /* JADX INFO: renamed from: document$delegate, reason: from kotlin metadata */
    private final Lazy document;
    private final Headers headers;
    private final boolean isSuccessful;
    private final Response okhttpResponse;
    private final ResponseParser parser;

    /* JADX INFO: renamed from: size$delegate, reason: from kotlin metadata */
    private final Lazy size;

    /* JADX INFO: renamed from: text$delegate, reason: from kotlin metadata */
    private final Lazy text;

    /* JADX INFO: renamed from: url$delegate, reason: from kotlin metadata */
    private final Lazy url;

    public NiceResponse(Response okhttpResponse, ResponseParser responseParser) {
        Intrinsics.checkNotNullParameter(okhttpResponse, "okhttpResponse");
        this.okhttpResponse = okhttpResponse;
        this.parser = responseParser;
        this.text = LazyKt.lazy(new Function0<String>() { // from class: com.lagradost.nicehttp.NiceResponse$text$2
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public final String invoke() throws IOException {
                String strString = this.this$0.getBody().string();
                _UtilCommonKt.closeQuietly(this.this$0.getBody());
                return strString;
            }
        });
        this.url = LazyKt.lazy(new Function0<String>() { // from class: com.lagradost.nicehttp.NiceResponse$url$2
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public final String invoke() {
                return this.this$0.getOkhttpResponse().request().url().toString();
            }
        });
        this.cookies = LazyKt.lazy(new Function0<Map<String, ? extends String>>() { // from class: com.lagradost.nicehttp.NiceResponse$cookies$2
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public final Map<String, ? extends String> invoke() {
                return NiceResponseKt.getCookies(this.this$0.getOkhttpResponse());
            }
        });
        this.body = LazyKt.lazy(new Function0<ResponseBody>() { // from class: com.lagradost.nicehttp.NiceResponse$body$2
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public final ResponseBody invoke() {
                return this.this$0.getOkhttpResponse().body();
            }
        });
        this.code = okhttpResponse.code();
        this.headers = okhttpResponse.headers();
        this.size = LazyKt.lazy(new Function0<Long>() { // from class: com.lagradost.nicehttp.NiceResponse$size$2
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final Long invoke() {
                String str = this.this$0.getOkhttpResponse().headers().get("Content-Length");
                if (str == null) {
                    str = this.this$0.getOkhttpResponse().headers().get("content-length");
                }
                if (str != null) {
                    return StringsKt.toLongOrNull(str);
                }
                return null;
            }
        });
        this.isSuccessful = okhttpResponse.getIsSuccessful();
        this.document = LazyKt.lazy(new Function0<Document>() { // from class: com.lagradost.nicehttp.NiceResponse$document$2
            {
                super(0);
            }

            @Override // kotlin.jvm.functions.Function0
            public final Document invoke() {
                return Jsoup.parse(this.this$0.getText());
            }
        });
    }

    public final Response getOkhttpResponse() {
        return this.okhttpResponse;
    }

    public final ResponseParser getParser() {
        return this.parser;
    }

    public final String getText() {
        return (String) this.text.getValue();
    }

    public final String getUrl() {
        return (String) this.url.getValue();
    }

    public final Map<String, String> getCookies() {
        return (Map) this.cookies.getValue();
    }

    public final ResponseBody getBody() {
        return (ResponseBody) this.body.getValue();
    }

    public final int getCode() {
        return this.code;
    }

    public final Headers getHeaders() {
        return this.headers;
    }

    public final Long getSize() {
        return (Long) this.size.getValue();
    }

    /* JADX INFO: renamed from: isSuccessful, reason: from getter */
    public final boolean getIsSuccessful() {
        return this.isSuccessful;
    }

    public final Document getDocument() {
        Object value = this.document.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (Document) value;
    }

    public final /* synthetic */ <T> T parsed() {
        ResponseParser parser = getParser();
        Intrinsics.checkNotNull(parser);
        String text = getText();
        Intrinsics.reifiedOperationMarker(4, "T");
        return (T) parser.parse(text, Reflection.getOrCreateKotlinClass(Object.class));
    }

    public final /* synthetic */ <T> T parsedSafe() {
        try {
            ResponseParser parser = getParser();
            Intrinsics.checkNotNull(parser);
            String text = getText();
            Intrinsics.reifiedOperationMarker(4, "T");
            return (T) parser.parseSafe(text, Reflection.getOrCreateKotlinClass(Object.class));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public String toString() {
        return getText();
    }
}
