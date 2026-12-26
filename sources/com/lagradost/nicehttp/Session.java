package com.lagradost.nicehttp;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.Intrinsics;
import okhttp3.Cookie;
import okhttp3.CookieJar;
import okhttp3.HttpUrl;
import okhttp3.OkHttpClient;

/* JADX INFO: compiled from: Session.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001:\u0001\u0005B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004¨\u0006\u0006"}, d2 = {"Lcom/lagradost/nicehttp/Session;", "Lcom/lagradost/nicehttp/Requests;", "client", "Lokhttp3/OkHttpClient;", "(Lokhttp3/OkHttpClient;)V", "CustomCookieJar", "library"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class Session extends Requests {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public Session(OkHttpClient client) {
        super(null, null, null, null, null, 0, null, 0L, null, 511, null);
        Intrinsics.checkNotNullParameter(client, "client");
        setBaseClient(client.newBuilder().cookieJar(new CustomCookieJar()).build());
    }

    /* JADX INFO: compiled from: Session.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\b\u0096\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0016\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00060\f2\u0006\u0010\r\u001a\u00020\u000eH\u0016J\u001e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\u000e2\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00020\u00060\fH\u0016R&\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\n¨\u0006\u0011"}, d2 = {"Lcom/lagradost/nicehttp/Session$CustomCookieJar;", "Lokhttp3/CookieJar;", "(Lcom/lagradost/nicehttp/Session;)V", "cookies", "", "", "Lokhttp3/Cookie;", "getCookies", "()Ljava/util/Map;", "setCookies", "(Ljava/util/Map;)V", "loadForRequest", "", "url", "Lokhttp3/HttpUrl;", "saveFromResponse", "", "library"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
    public class CustomCookieJar implements CookieJar {
        private Map<String, Cookie> cookies = MapsKt.emptyMap();

        public CustomCookieJar() {
        }

        public final Map<String, Cookie> getCookies() {
            return this.cookies;
        }

        public final void setCookies(Map<String, Cookie> map) {
            Intrinsics.checkNotNullParameter(map, "<set-?>");
            this.cookies = map;
        }

        @Override // okhttp3.CookieJar
        public List<Cookie> loadForRequest(HttpUrl url) {
            Intrinsics.checkNotNullParameter(url, "url");
            return CollectionsKt.toList(this.cookies.values());
        }

        @Override // okhttp3.CookieJar
        public void saveFromResponse(HttpUrl url, List<Cookie> cookies) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(cookies, "cookies");
            Map<String, Cookie> map = this.cookies;
            List<Cookie> list = cookies;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (Cookie cookie : list) {
                arrayList.add(TuplesKt.to(cookie.name(), cookie));
            }
            this.cookies = MapsKt.plus(map, arrayList);
        }
    }
}
