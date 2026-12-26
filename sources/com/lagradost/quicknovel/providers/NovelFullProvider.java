package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.quicknovel.common.R;
import kotlin.Metadata;

/* JADX INFO: compiled from: NovelFullProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\bX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0010R\u0014\u0010\u0013\u001a\u00020\u0004X\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0006¨\u0006\u0015"}, d2 = {"Lcom/lagradost/quicknovel/providers/NovelFullProvider;", "Lcom/lagradost/quicknovel/providers/AllNovelProvider;", "()V", "hasMainPage", "", "getHasMainPage", "()Z", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "requireMobilUserAgent", "getRequireMobilUserAgent", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class NovelFullProvider extends AllNovelProvider {
    private final String name = "NovelFull";
    private final int iconId = R.drawable.icon_novelfull;
    private final String mainUrl = "https://novelfull.com";
    private final boolean hasMainPage = true;
    private final int iconBackgroundId = R.color.white;
    private final boolean requireMobilUserAgent = true;

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public boolean getHasMainPage() {
        return this.hasMainPage;
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider, com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }

    @Override // com.lagradost.quicknovel.providers.AllNovelProvider
    public boolean getRequireMobilUserAgent() {
        return this.requireMobilUserAgent;
    }
}
