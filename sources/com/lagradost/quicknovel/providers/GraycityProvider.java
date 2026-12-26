package com.lagradost.quicknovel.providers;

import androidx.constraintlayout.widget.ConstraintLayout;
import com.lagradost.quicknovel.common.R;
import kotlin.Metadata;

/* JADX INFO: compiled from: GraycityProvider.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0005\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0014\u0010\r\u001a\u00020\nX\u0096D¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\f¨\u0006\u000f"}, d2 = {"Lcom/lagradost/quicknovel/providers/GraycityProvider;", "Lcom/lagradost/quicknovel/providers/ReadfromnetProviderBase;", "()V", "iconBackgroundId", "", "getIconBackgroundId", "()Ljava/lang/Integer;", "iconId", "getIconId", "mainUrl", "", "getMainUrl", "()Ljava/lang/String;", "name", "getName", "app_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final class GraycityProvider extends ReadfromnetProviderBase {
    private final String name = "Graycity";
    private final String mainUrl = "https://graycity.net";
    private final int iconId = R.drawable.icon_readfromnet;
    private final int iconBackgroundId = R.color.wuxiaWorldOnlineColor;

    @Override // com.lagradost.quicknovel.providers.ReadfromnetProviderBase, com.lagradost.quicknovel.MainAPI
    public String getName() {
        return this.name;
    }

    @Override // com.lagradost.quicknovel.providers.ReadfromnetProviderBase, com.lagradost.quicknovel.MainAPI
    public String getMainUrl() {
        return this.mainUrl;
    }

    @Override // com.lagradost.quicknovel.providers.ReadfromnetProviderBase, com.lagradost.quicknovel.MainAPI
    public Integer getIconId() {
        return Integer.valueOf(this.iconId);
    }

    @Override // com.lagradost.quicknovel.providers.ReadfromnetProviderBase, com.lagradost.quicknovel.MainAPI
    public Integer getIconBackgroundId() {
        return Integer.valueOf(this.iconBackgroundId);
    }
}
