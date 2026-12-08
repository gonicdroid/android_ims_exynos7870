.class public final enum Lcom/sec/internal/ims/im/MsrpResponse;
.super Ljava/lang/Enum;
.source "MsrpResponse.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IEnumerationWithId;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MsrpResponse;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/MsrpResponse;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_200_SUCCESSFUL_TRANSACTION:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_400_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_403_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_408_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_413_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_415_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_423_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_481_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_501_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_506_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/MsrpResponse;

.field public static final enum MSRP_UNKNOWN_RESPONSE:Lcom/sec/internal/ims/im/MsrpResponse;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/MsrpResponse;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 7
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v1, 0x0

    const-string v2, "MSRP_200_SUCCESSFUL_TRANSACTION"

    const/16 v3, 0xc8

    invoke-direct {v0, v2, v1, v3}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_200_SUCCESSFUL_TRANSACTION:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 8
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v2, 0x1

    const-string v3, "MSRP_400_REQUEST_UNINTELLIGIBLE"

    const/16 v4, 0x190

    invoke-direct {v0, v3, v2, v4}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_400_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 9
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v3, 0x2

    const-string v4, "MSRP_403_ACTION_NOT_ALLOWED"

    const/16 v5, 0x193

    invoke-direct {v0, v4, v3, v5}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_403_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 10
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v4, 0x3

    const-string v5, "MSRP_408_TRANSACTION_TIMED_OUT"

    const/16 v6, 0x198

    invoke-direct {v0, v5, v4, v6}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_408_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 11
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v5, 0x4

    const-string v6, "MSRP_413_DO_NOT_SEND_THIS_MESSAGE"

    const/16 v7, 0x19d

    invoke-direct {v0, v6, v5, v7}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_413_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 12
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v6, 0x5

    const-string v7, "MSRP_415_UNKNOWN_CONTENT_TYPE"

    const/16 v8, 0x19f

    invoke-direct {v0, v7, v6, v8}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_415_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 13
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v7, 0x6

    const-string v8, "MSRP_423_PARAMETERS_OUT_OF_BOUND"

    const/16 v9, 0x1a7

    invoke-direct {v0, v8, v7, v9}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_423_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 14
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/4 v8, 0x7

    const-string v9, "MSRP_481_SESSION_DOES_NOT_EXIST"

    const/16 v10, 0x1e1

    invoke-direct {v0, v9, v8, v10}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_481_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 15
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/16 v9, 0x8

    const-string v10, "MSRP_501_UNKNOWN_METHOD"

    const/16 v11, 0x1f5

    invoke-direct {v0, v10, v9, v11}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_501_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 16
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/16 v10, 0x9

    const-string v11, "MSRP_506_SESSION_ON_OTHER_CONNECTION"

    const/16 v12, 0x1fa

    invoke-direct {v0, v11, v10, v12}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_506_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 18
    new-instance v0, Lcom/sec/internal/ims/im/MsrpResponse;

    const/16 v11, 0xa

    const-string v12, "MSRP_UNKNOWN_RESPONSE"

    const/16 v13, 0x3e7

    invoke-direct {v0, v12, v11, v13}, Lcom/sec/internal/ims/im/MsrpResponse;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_UNKNOWN_RESPONSE:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 6
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/sec/internal/ims/im/MsrpResponse;

    sget-object v12, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_200_SUCCESSFUL_TRANSACTION:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v12, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_400_REQUEST_UNINTELLIGIBLE:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_403_ACTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_408_TRANSACTION_TIMED_OUT:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_413_DO_NOT_SEND_THIS_MESSAGE:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_415_UNKNOWN_CONTENT_TYPE:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_423_PARAMETERS_OUT_OF_BOUND:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_481_SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_501_UNKNOWN_METHOD:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_506_SESSION_ON_OTHER_CONNECTION:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_UNKNOWN_RESPONSE:Lcom/sec/internal/ims/im/MsrpResponse;

    aput-object v1, v0, v11

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->$VALUES:[Lcom/sec/internal/ims/im/MsrpResponse;

    .line 20
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/MsrpResponse;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 25
    iput p3, p0, Lcom/sec/internal/ims/im/MsrpResponse;->id:I

    .line 26
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/MsrpResponse;
    .locals 3
    .param p0, "id"    # I

    .line 39
    sget-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->MSRP_UNKNOWN_RESPONSE:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 41
    .local v0, "response":Lcom/sec/internal/ims/im/MsrpResponse;
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/MsrpResponse;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MsrpResponse;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 44
    goto :goto_0

    .line 42
    :catch_0
    move-exception v1

    .line 43
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 45
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MsrpResponse;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 6
    const-class v0, Lcom/sec/internal/ims/im/MsrpResponse;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MsrpResponse;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MsrpResponse;
    .locals 1

    .line 6
    sget-object v0, Lcom/sec/internal/ims/im/MsrpResponse;->$VALUES:[Lcom/sec/internal/ims/im/MsrpResponse;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MsrpResponse;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MsrpResponse;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/MsrpResponse;
    .locals 1
    .param p1, "id"    # I

    .line 35
    invoke-static {p1}, Lcom/sec/internal/ims/im/MsrpResponse;->fromId(I)Lcom/sec/internal/ims/im/MsrpResponse;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 6
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MsrpResponse;->getFromId(I)Lcom/sec/internal/ims/im/MsrpResponse;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/sec/internal/ims/im/MsrpResponse;->id:I

    return v0
.end method
