package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.quicknovel.common.R;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0002\b\t\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\b\u0002\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006j\u0002\b\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\nj\u0002\b\u000b¨\u0006\f"}, d2 = {"Lcom/lagradost/quicknovel/ReleaseStatus;", "", "resource", "", "(Ljava/lang/String;II)V", "getResource", "()I", "Ongoing", "Completed", "Paused", "Dropped", "Stubbed", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public enum ReleaseStatus {
    Ongoing(R.string.ongoing),
    Completed(R.string.completed),
    Paused(R.string.paused),
    Dropped(R.string.dropped),
    Stubbed(R.string.stubbed);

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final int resource;

    public static EnumEntries<ReleaseStatus> getEntries() {
        return $ENTRIES;
    }

    ReleaseStatus(int i) {
        this.resource = i;
    }

    public final int getResource() {
        return this.resource;
    }
}
