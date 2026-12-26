package okhttp3.internal;

import androidx.constraintlayout.widget.ConstraintLayout;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import okio.Buffer;

/* JADX INFO: compiled from: -HttpUrlJvm.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\bÀ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002JU\u0010\u0003\u001a\u00020\u0004*\u00020\u00042\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00062\u0006\u0010\b\u001a\u00020\u00042\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\n2\b\b\u0002\u0010\f\u001a\u00020\n2\b\b\u0002\u0010\r\u001a\u00020\nH\u0000¢\u0006\u0002\b\u000eJ1\u0010\u000f\u001a\u00020\u0010*\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\nH\u0000¢\u0006\u0002\b\u0013¨\u0006\u0014"}, d2 = {"Lokhttp3/internal/HttpUrlCommon;", "", "()V", "canonicalize", "", "pos", "", "limit", "encodeSet", "alreadyEncoded", "", "strict", "plusIsSpace", "unicodeAllowed", "canonicalize$okhttp", "writePercentDecoded", "", "Lokio/Buffer;", "encoded", "writePercentDecoded$okhttp", "okhttp"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class HttpUrlCommon {
    public static final HttpUrlCommon INSTANCE = new HttpUrlCommon();

    private HttpUrlCommon() {
    }

    public final void writePercentDecoded$okhttp(Buffer buffer, String encoded, int i, int i2, boolean z) {
        int i3;
        Intrinsics.checkNotNullParameter(buffer, "<this>");
        Intrinsics.checkNotNullParameter(encoded, "encoded");
        while (i < i2) {
            int iCodePointAt = encoded.codePointAt(i);
            if (iCodePointAt == 37 && (i3 = i + 2) < i2) {
                int hexDigit = _UtilCommonKt.parseHexDigit(encoded.charAt(i + 1));
                int hexDigit2 = _UtilCommonKt.parseHexDigit(encoded.charAt(i3));
                if (hexDigit != -1 && hexDigit2 != -1) {
                    buffer.writeByte((hexDigit << 4) + hexDigit2);
                    i = Character.charCount(iCodePointAt) + i3;
                } else {
                    buffer.writeUtf8CodePoint(iCodePointAt);
                    i += Character.charCount(iCodePointAt);
                }
            } else if (iCodePointAt == 43 && z) {
                buffer.writeByte(32);
                i++;
            } else {
                buffer.writeUtf8CodePoint(iCodePointAt);
                i += Character.charCount(iCodePointAt);
            }
        }
    }

    public final String canonicalize$okhttp(String str, int i, int i2, String encodeSet, boolean z, boolean z2, boolean z3, boolean z4) {
        Intrinsics.checkNotNullParameter(str, "<this>");
        Intrinsics.checkNotNullParameter(encodeSet, "encodeSet");
        return JvmHttpUrl.INSTANCE.canonicalizeWithCharset$okhttp(str, (128 & 1) != 0 ? 0 : i, (128 & 2) != 0 ? str.length() : i2, encodeSet, (128 & 8) != 0 ? false : z, (128 & 16) != 0 ? false : z2, (128 & 32) != 0 ? false : z3, (128 & 64) != 0 ? false : z4, (128 & 128) != 0 ? null : null);
    }
}
