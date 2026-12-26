package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0015\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000bJ\u0010\u0010\u0016\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0010J>\u0010\u0017\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\bHÆ\u0001¢\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u00062\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000e¨\u0006\u001d"}, d2 = {"Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;", "", "title", "", "permalink", "locked", "", "price", "", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V", "getLocked", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getPermalink", "()Ljava/lang/String;", "getPrice", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getTitle", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
final /* data */ class ShanghaiFantasyChapter {
    private final Boolean locked;
    private final String permalink;
    private final Integer price;
    private final String title;

    public static /* synthetic */ ShanghaiFantasyChapter copy$default(ShanghaiFantasyChapter shanghaiFantasyChapter, String str, String str2, Boolean bool, Integer num, int i, Object obj) {
        if ((i & 1) != 0) {
            str = shanghaiFantasyChapter.title;
        }
        if ((i & 2) != 0) {
            str2 = shanghaiFantasyChapter.permalink;
        }
        if ((i & 4) != 0) {
            bool = shanghaiFantasyChapter.locked;
        }
        if ((i & 8) != 0) {
            num = shanghaiFantasyChapter.price;
        }
        return shanghaiFantasyChapter.copy(str, str2, bool, num);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getPermalink() {
        return this.permalink;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final Boolean getLocked() {
        return this.locked;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Integer getPrice() {
        return this.price;
    }

    public final ShanghaiFantasyChapter copy(String title, String permalink, Boolean locked, Integer price) {
        return new ShanghaiFantasyChapter(title, permalink, locked, price);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ShanghaiFantasyChapter)) {
            return false;
        }
        ShanghaiFantasyChapter shanghaiFantasyChapter = (ShanghaiFantasyChapter) other;
        return Intrinsics.areEqual(this.title, shanghaiFantasyChapter.title) && Intrinsics.areEqual(this.permalink, shanghaiFantasyChapter.permalink) && Intrinsics.areEqual(this.locked, shanghaiFantasyChapter.locked) && Intrinsics.areEqual(this.price, shanghaiFantasyChapter.price);
    }

    public int hashCode() {
        String str = this.title;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.permalink;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        Boolean bool = this.locked;
        int iHashCode3 = (iHashCode2 + (bool == null ? 0 : bool.hashCode())) * 31;
        Integer num = this.price;
        return iHashCode3 + (num != null ? num.hashCode() : 0);
    }

    public String toString() {
        return "ShanghaiFantasyChapter(title=" + this.title + ", permalink=" + this.permalink + ", locked=" + this.locked + ", price=" + this.price + ")";
    }

    public ShanghaiFantasyChapter(String str, String str2, Boolean bool, Integer num) {
        this.title = str;
        this.permalink = str2;
        this.locked = bool;
        this.price = num;
    }

    public /* synthetic */ ShanghaiFantasyChapter(String str, String str2, Boolean bool, Integer num, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, bool, (i & 8) != 0 ? null : num);
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getPermalink() {
        return this.permalink;
    }

    public final Boolean getLocked() {
        return this.locked;
    }

    public final Integer getPrice() {
        return this.price;
    }
}
