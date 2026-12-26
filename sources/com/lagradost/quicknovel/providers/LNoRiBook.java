package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LNoRiProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B+\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006¢\u0006\u0002\u0010\bJ\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006HÆ\u0003J3\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u001b\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u00068\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lcom/lagradost/quicknovel/providers/LNoRiBook;", "", "type", "", "name", "hasPart", "", "Lcom/lagradost/quicknovel/providers/LNoRiVolume;", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V", "getHasPart", "()Ljava/util/List;", "getName", "()Ljava/lang/String;", "getType", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
final /* data */ class LNoRiBook {
    private final List<LNoRiVolume> hasPart;
    private final String name;
    private final String type;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ LNoRiBook copy$default(LNoRiBook lNoRiBook, String str, String str2, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            str = lNoRiBook.type;
        }
        if ((i & 2) != 0) {
            str2 = lNoRiBook.name;
        }
        if ((i & 4) != 0) {
            list = lNoRiBook.hasPart;
        }
        return lNoRiBook.copy(str, str2, list);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getType() {
        return this.type;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    public final List<LNoRiVolume> component3() {
        return this.hasPart;
    }

    public final LNoRiBook copy(String type, String name, List<LNoRiVolume> hasPart) {
        return new LNoRiBook(type, name, hasPart);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof LNoRiBook)) {
            return false;
        }
        LNoRiBook lNoRiBook = (LNoRiBook) other;
        return Intrinsics.areEqual(this.type, lNoRiBook.type) && Intrinsics.areEqual(this.name, lNoRiBook.name) && Intrinsics.areEqual(this.hasPart, lNoRiBook.hasPart);
    }

    public int hashCode() {
        String str = this.type;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.name;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        List<LNoRiVolume> list = this.hasPart;
        return iHashCode2 + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "LNoRiBook(type=" + this.type + ", name=" + this.name + ", hasPart=" + this.hasPart + ")";
    }

    public LNoRiBook(String str, String str2, List<LNoRiVolume> list) {
        this.type = str;
        this.name = str2;
        this.hasPart = list;
    }

    public /* synthetic */ LNoRiBook(String str, String str2, List list, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, (i & 4) != 0 ? null : list);
    }

    @JsonProperty("@type")
    public final String getType() {
        return this.type;
    }

    @JsonProperty("name")
    public final String getName() {
        return this.name;
    }

    @JsonProperty("hasPart")
    public final List<LNoRiVolume> getHasPart() {
        return this.hasPart;
    }
}
