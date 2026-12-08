.class public final enum Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
.super Ljava/lang/Enum;
.source "RcsHqmAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RcsHqmAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RCSA_ATRE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum CHANGE_AIRPLANE:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum CHANGE_MSG_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum CHANGE_SWVERSION:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum EXPIRE_VALIDITY:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum FROM_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum FROM_REGI:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum PUSH_SMS:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum REJECT_LTE:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum SIM_SWAP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

.field public static final enum VERSION_ZERO:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 118
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v1, 0x0

    const-string v2, "INIT"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 119
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v2, 0x1

    const-string v3, "FROM_REGI"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_REGI:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 120
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v3, 0x2

    const-string v4, "FROM_APP"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 121
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v4, 0x3

    const-string v5, "SIM_SWAP"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->SIM_SWAP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 122
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v5, 0x4

    const-string v6, "CHANGE_MSG_APP"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_MSG_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 123
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v6, 0x5

    const-string v7, "REJECT_LTE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->REJECT_LTE:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 124
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v7, 0x6

    const-string v8, "VERSION_ZERO"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->VERSION_ZERO:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 125
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/4 v8, 0x7

    const-string v9, "CHANGE_SWVERSION"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_SWVERSION:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 126
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/16 v9, 0x8

    const-string v10, "CHANGE_AIRPLANE"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_AIRPLANE:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 127
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/16 v10, 0x9

    const-string v11, "PUSH_SMS"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->PUSH_SMS:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 128
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    const/16 v11, 0xa

    const-string v12, "EXPIRE_VALIDITY"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->EXPIRE_VALIDITY:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    .line 117
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    sget-object v12, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v12, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_REGI:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->SIM_SWAP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_MSG_APP:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->REJECT_LTE:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->VERSION_ZERO:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_SWVERSION:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->CHANGE_AIRPLANE:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->PUSH_SMS:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->EXPIRE_VALIDITY:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    aput-object v1, v0, v11

    sput-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->$VALUES:[Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 117
    const-class v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;
    .locals 1

    .line 117
    sget-object v0, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->$VALUES:[Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    return-object v0
.end method
