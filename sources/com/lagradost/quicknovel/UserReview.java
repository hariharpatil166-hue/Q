package com.lagradost.quicknovel;

import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainAPI.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0016\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001B[\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\t\u0012\u001a\u0010\n\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00030\f\u0018\u00010\u000b¢\u0006\u0002\u0010\rJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\tHÆ\u0003¢\u0006\u0002\u0010\u0011J\u001d\u0010\u001f\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00030\f\u0018\u00010\u000bHÆ\u0003Jr\u0010 \u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\u001c\b\u0002\u0010\n\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00030\f\u0018\u00010\u000bHÆ\u0001¢\u0006\u0002\u0010!J\u0013\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020\tHÖ\u0001J\t\u0010&\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0015\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0010\u0010\u0011R%\u0010\n\u001a\u0016\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00030\f\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u000fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u000fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u000f¨\u0006'"}, d2 = {"Lcom/lagradost/quicknovel/UserReview;", "", "review", "", "reviewTitle", "username", "reviewDate", "avatarUrl", "rating", "", "ratings", "", "Lkotlin/Pair;", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V", "getAvatarUrl", "()Ljava/lang/String;", "getRating", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getRatings", "()Ljava/util/List;", "getReview", "getReviewDate", "getReviewTitle", "getUsername", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)Lcom/lagradost/quicknovel/UserReview;", "equals", "", "other", "hashCode", "toString", "common_release"}, k = 1, mv = {1, 9, 0}, xi = ConstraintLayout.LayoutParams.Table.LAYOUT_CONSTRAINT_VERTICAL_CHAINSTYLE)
public final /* data */ class UserReview {
    private final String avatarUrl;
    private final Integer rating;
    private final List<Pair<Integer, String>> ratings;
    private final String review;
    private final String reviewDate;
    private final String reviewTitle;
    private final String username;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ UserReview copy$default(UserReview userReview, String str, String str2, String str3, String str4, String str5, Integer num, List list, int i, Object obj) {
        if ((i & 1) != 0) {
            str = userReview.review;
        }
        if ((i & 2) != 0) {
            str2 = userReview.reviewTitle;
        }
        String str6 = str2;
        if ((i & 4) != 0) {
            str3 = userReview.username;
        }
        String str7 = str3;
        if ((i & 8) != 0) {
            str4 = userReview.reviewDate;
        }
        String str8 = str4;
        if ((i & 16) != 0) {
            str5 = userReview.avatarUrl;
        }
        String str9 = str5;
        if ((i & 32) != 0) {
            num = userReview.rating;
        }
        Integer num2 = num;
        if ((i & 64) != 0) {
            list = userReview.ratings;
        }
        return userReview.copy(str, str6, str7, str8, str9, num2, list);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getReview() {
        return this.review;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getReviewTitle() {
        return this.reviewTitle;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getUsername() {
        return this.username;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getReviewDate() {
        return this.reviewDate;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getAvatarUrl() {
        return this.avatarUrl;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final Integer getRating() {
        return this.rating;
    }

    public final List<Pair<Integer, String>> component7() {
        return this.ratings;
    }

    public final UserReview copy(String review, String reviewTitle, String username, String reviewDate, String avatarUrl, Integer rating, List<Pair<Integer, String>> ratings) {
        Intrinsics.checkNotNullParameter(review, "review");
        return new UserReview(review, reviewTitle, username, reviewDate, avatarUrl, rating, ratings);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof UserReview)) {
            return false;
        }
        UserReview userReview = (UserReview) other;
        return Intrinsics.areEqual(this.review, userReview.review) && Intrinsics.areEqual(this.reviewTitle, userReview.reviewTitle) && Intrinsics.areEqual(this.username, userReview.username) && Intrinsics.areEqual(this.reviewDate, userReview.reviewDate) && Intrinsics.areEqual(this.avatarUrl, userReview.avatarUrl) && Intrinsics.areEqual(this.rating, userReview.rating) && Intrinsics.areEqual(this.ratings, userReview.ratings);
    }

    public int hashCode() {
        int iHashCode = this.review.hashCode() * 31;
        String str = this.reviewTitle;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.username;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.reviewDate;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.avatarUrl;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        Integer num = this.rating;
        int iHashCode6 = (iHashCode5 + (num == null ? 0 : num.hashCode())) * 31;
        List<Pair<Integer, String>> list = this.ratings;
        return iHashCode6 + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "UserReview(review=" + this.review + ", reviewTitle=" + this.reviewTitle + ", username=" + this.username + ", reviewDate=" + this.reviewDate + ", avatarUrl=" + this.avatarUrl + ", rating=" + this.rating + ", ratings=" + this.ratings + ")";
    }

    public UserReview(String review, String str, String str2, String str3, String str4, Integer num, List<Pair<Integer, String>> list) {
        Intrinsics.checkNotNullParameter(review, "review");
        this.review = review;
        this.reviewTitle = str;
        this.username = str2;
        this.reviewDate = str3;
        this.avatarUrl = str4;
        this.rating = num;
        this.ratings = list;
    }

    public final String getReview() {
        return this.review;
    }

    public final String getReviewTitle() {
        return this.reviewTitle;
    }

    public final String getUsername() {
        return this.username;
    }

    public final String getReviewDate() {
        return this.reviewDate;
    }

    public final String getAvatarUrl() {
        return this.avatarUrl;
    }

    public final Integer getRating() {
        return this.rating;
    }

    public final List<Pair<Integer, String>> getRatings() {
        return this.ratings;
    }
}
