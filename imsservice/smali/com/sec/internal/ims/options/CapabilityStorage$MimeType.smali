.class final enum Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;
.super Ljava/lang/Enum;
.source "CapabilityStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityStorage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "MimeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum BLOCKING_STATE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum BLOCKING_TIMESTAMP:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum CAPABILITY_EXTENSIONS:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum CAPABILITY_FILE_TRANSFER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum CAPABILITY_GEOLOCATION_PUSH:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum CAPABILITY_IMAGE_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum CAPABILITY_IM_SESSION:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum CAPABILITY_VIDEO_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum NUMBER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field public static final enum REGISTRATION_STATE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

.field private static mValueToEnum:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mDetails:I

.field private mSummary:I

.field private mValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 93
    new-instance v6, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v1, "NUMBER"

    const/4 v2, 0x0

    const-string/jumbo v3, "vnd.android.cursor.item/com.gsma.services.rcs.number"

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v6, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->NUMBER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 94
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v8, "REGISTRATION_STATE"

    const/4 v9, 0x1

    const-string/jumbo v10, "vnd.android.cursor.item/com.gsma.services.rcs.registration-state"

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->REGISTRATION_STATE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 95
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v2, "CAPABILITY_IMAGE_SHARE"

    const/4 v3, 0x2

    const-string/jumbo v4, "vnd.android.cursor.item/com.gsma.services.rcs.image-share"

    const v5, 0x7f060029

    const v6, 0x7f060028

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_IMAGE_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 97
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v8, "CAPABILITY_VIDEO_SHARE"

    const/4 v9, 0x3

    const-string/jumbo v10, "vnd.android.cursor.item/com.gsma.services.rcs.video-share"

    const v11, 0x7f060036

    const v12, 0x7f060035

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_VIDEO_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 99
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v2, "CAPABILITY_IM_SESSION"

    const/4 v3, 0x4

    const-string/jumbo v4, "vnd.android.cursor.item/com.gsma.services.rcs.im-session"

    const v5, 0x7f060027

    const v6, 0x7f060026

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_IM_SESSION:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 101
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v8, "CAPABILITY_FILE_TRANSFER"

    const/4 v9, 0x5

    const-string/jumbo v10, "vnd.android.cursor.item/com.gsma.services.rcs.file-transfer"

    const v11, 0x7f060022

    const v12, 0x7f060021

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_FILE_TRANSFER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 103
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v2, "CAPABILITY_GEOLOCATION_PUSH"

    const/4 v3, 0x6

    const-string/jumbo v4, "vnd.android.cursor.item/com.gsma.services.rcs.geoloc-push"

    const v5, 0x7f060024

    const v6, 0x7f060023

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_GEOLOCATION_PUSH:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 105
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v8, "CAPABILITY_EXTENSIONS"

    const/4 v9, 0x7

    const-string/jumbo v10, "vnd.android.cursor.item/com.gsma.services.rcs.extensions"

    const v11, 0x7f060020

    const v12, 0x7f06001f

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_EXTENSIONS:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 107
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v2, "BLOCKING_STATE"

    const/16 v3, 0x8

    const-string/jumbo v4, "vnd.android.cursor.item/com.gsma.services.rcs.blocking-state"

    const/4 v5, -0x1

    const/4 v6, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->BLOCKING_STATE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 108
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const-string v8, "BLOCKING_TIMESTAMP"

    const/16 v9, 0x9

    const-string/jumbo v10, "vnd.android.cursor.item/com.gsma.services.rcs.blocking-timestamp"

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;-><init>(Ljava/lang/String;ILjava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->BLOCKING_TIMESTAMP:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 92
    const/16 v0, 0xa

    new-array v0, v0, [Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->NUMBER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->REGISTRATION_STATE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_IMAGE_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_VIDEO_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x3

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_IM_SESSION:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x4

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_FILE_TRANSFER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x5

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_GEOLOCATION_PUSH:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x6

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_EXTENSIONS:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/4 v3, 0x7

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->BLOCKING_STATE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/16 v3, 0x8

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->BLOCKING_TIMESTAMP:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    const/16 v3, 0x9

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->$VALUES:[Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 120
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mValueToEnum:Ljava/util/Map;

    .line 123
    invoke-static {}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->values()[Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 124
    .local v3, "entry":Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;
    sget-object v4, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mValueToEnum:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->getMimeType()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    .end local v3    # "entry":Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 126
    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;II)V
    .locals 0
    .param p3, "value"    # Ljava/lang/String;
    .param p4, "summaryStrRsc"    # I
    .param p5, "detailStrRsc"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 114
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 115
    iput-object p3, p0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mValue:Ljava/lang/String;

    .line 116
    iput p4, p0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mSummary:I

    .line 117
    iput p5, p0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mDetails:I

    .line 118
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 92
    const-class v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;
    .locals 1

    .line 92
    sget-object v0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->$VALUES:[Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    return-object v0
.end method


# virtual methods
.method public getDetails()I
    .locals 1

    .line 146
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mDetails:I

    return v0
.end method

.method public final getMimeType()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mValue:Ljava/lang/String;

    return-object v0
.end method

.method public getSummary()I
    .locals 1

    .line 142
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->mSummary:I

    return v0
.end method
