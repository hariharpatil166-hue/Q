package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ShanghaiFantasyProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B#\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0001¢\u0006\u0002\u0010\u0006J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0001HÆ\u0003J-\u0010\u000f\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0001HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0001¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\n¨\u0006\u0016"}, d2 = {"Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;", "", "title", "", "permalink", "novelImage", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V", "getNovelImage", "()Ljava/lang/Object;", "getPermalink", "()Ljava/lang/String;", "getTitle", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
final /* data */ class ShanghaiFantasyNovel {
    private final Object novelImage;
    private final String permalink;
    private final String title;

    public static /* synthetic */ ShanghaiFantasyNovel copy$default(ShanghaiFantasyNovel shanghaiFantasyNovel, String str, String str2, Object obj, int i, Object obj2) {
        if ((i & 1) != 0) {
            str = shanghaiFantasyNovel.title;
        }
        if ((i & 2) != 0) {
            str2 = shanghaiFantasyNovel.permalink;
        }
        if ((i & 4) != 0) {
            obj = shanghaiFantasyNovel.novelImage;
        }
        return shanghaiFantasyNovel.copy(str, str2, obj);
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
    public final Object getNovelImage() {
        return this.novelImage;
    }

    public final ShanghaiFantasyNovel copy(String title, String permalink, Object novelImage) {
        return new ShanghaiFantasyNovel(title, permalink, novelImage);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ShanghaiFantasyNovel)) {
            return false;
        }
        ShanghaiFantasyNovel shanghaiFantasyNovel = (ShanghaiFantasyNovel) other;
        return Intrinsics.areEqual(this.title, shanghaiFantasyNovel.title) && Intrinsics.areEqual(this.permalink, shanghaiFantasyNovel.permalink) && Intrinsics.areEqual(this.novelImage, shanghaiFantasyNovel.novelImage);
    }

    public int hashCode() {
        String str = this.title;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.permalink;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        Object obj = this.novelImage;
        return iHashCode2 + (obj != null ? obj.hashCode() : 0);
    }

    public String toString() {
        return "ShanghaiFantasyNovel(title=" + this.title + ", permalink=" + this.permalink + ", novelImage=" + this.novelImage + ")";
    }

    public ShanghaiFantasyNovel(String str, String str2, Object obj) {
        this.title = str;
        this.permalink = str2;
        this.novelImage = obj;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getPermalink() {
        return this.permalink;
    }

    public final Object getNovelImage() {
        return this.novelImage;
    }
}
