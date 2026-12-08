.class public final enum Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;
.super Ljava/lang/Enum;
.source "ProvisionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NewUserOptInCase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

.field public static final enum DEFAULT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

.field public static final enum DELETE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

.field public static final enum ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;


# instance fields
.field private final mId:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 103
    new-instance v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    const/4 v1, 0x0

    const-string v2, "DEFAULT"

    const/4 v3, -0x1

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DEFAULT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    new-instance v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    const/4 v2, 0x1

    const-string v3, "ERR"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    new-instance v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    const/4 v3, 0x2

    const-string v4, "DELETE"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DELETE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    .line 102
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    sget-object v4, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DEFAULT:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->ERR:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->DELETE:Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->$VALUES:[Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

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

    .line 106
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 107
    iput p3, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->mId:I

    .line 108
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 102
    const-class v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;
    .locals 1

    .line 102
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->$VALUES:[Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 111
    iget v0, p0, Lcom/sec/internal/ims/cmstore/ambs/provision/ProvisionHelper$NewUserOptInCase;->mId:I

    return v0
.end method
