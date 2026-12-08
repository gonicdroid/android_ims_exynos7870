.class public final enum Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;
.super Ljava/lang/Enum;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsLogAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "REGI_REQC"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field public static final enum DE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field public static final enum HAND_OVER:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field public static final enum INITIAL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field public static final enum REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field public static final enum RE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;


# instance fields
.field private mCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 523
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 524
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    const/4 v2, 0x1

    const-string v3, "INITIAL"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->INITIAL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 525
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    const/4 v3, 0x2

    const-string v4, "REFRESH"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 526
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    const/4 v4, 0x3

    const-string v5, "HAND_OVER"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->HAND_OVER:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 527
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    const/4 v5, 0x4

    const-string v6, "RE_REGI"

    invoke-direct {v0, v6, v5, v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->RE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 528
    new-instance v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    const/4 v6, 0x5

    const-string v7, "DE_REGI"

    const/16 v8, 0x9

    invoke-direct {v0, v7, v6, v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->DE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    .line 521
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    sget-object v7, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    aput-object v7, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->INITIAL:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->HAND_OVER:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->RE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->DE_REGI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    aput-object v1, v0, v6

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "code"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 532
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 533
    iput p3, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->mCode:I

    .line 534
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 521
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;
    .locals 1

    .line 521
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->$VALUES:[Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 537
    iget v0, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;->mCode:I

    return v0
.end method
