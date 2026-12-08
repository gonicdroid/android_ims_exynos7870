.class public final enum Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;
.super Ljava/lang/Enum;
.source "CallLogQueryBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CallPresentation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

.field public static final enum PRESENTATION_ALLOWED:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;


# instance fields
.field private final mId:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 42
    new-instance v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "PRESENTATION_ALLOWED"

    invoke-direct {v0, v3, v2, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->PRESENTATION_ALLOWED:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    .line 41
    new-array v0, v1, [Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    sget-object v1, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->PRESENTATION_ALLOWED:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->$VALUES:[Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "id"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 46
    iput p3, p0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->mId:I

    .line 47
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 41
    const-class v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;
    .locals 1

    .line 41
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->$VALUES:[Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder$CallPresentation;->mId:I

    return v0
.end method
