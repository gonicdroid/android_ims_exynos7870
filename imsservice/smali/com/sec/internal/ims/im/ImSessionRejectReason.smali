.class public final enum Lcom/sec/internal/ims/im/ImSessionRejectReason;
.super Ljava/lang/Enum;
.source "ImSessionRejectReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/ImSessionRejectReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum ANONYMITY_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum CHATBOT_PROFILE_RETRIEVAL_FAIL:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum FORBIDDEN:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum FUNCTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum GC_FORCE_CLOSE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum ISFOCUS_ALREADY_ASSIGNED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum NO_DESTINATIONS:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum NO_MESSAGES:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum SIZE_EXCEEDED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum TOO_MANY_PARTICIPANTS:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

.field public static final enum VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;


# instance fields
.field private final mSipCode:I

.field private final mWarningCode:I

.field private final mWarningText:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 18
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v1, 0x0

    const-string v2, "VOLUNTARILY"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 20
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const-string v4, "INVOLUNTARILY"

    const/4 v5, 0x1

    const/16 v6, 0x1f7

    const/4 v7, -0x1

    const-string v8, "Service Unavailable, User Dreged"

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 22
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v2, 0x2

    const-string v3, "DEDICATED_BEARER_UNAVAILABLE_TIMEOUT"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 24
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v3, 0x3

    const-string v4, "GC_FORCE_CLOSE"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->GC_FORCE_CLOSE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 25
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const-string v6, "TEMPORARILY_UNAVAILABLE"

    const/4 v7, 0x4

    const/16 v8, 0x1e0

    const/4 v9, -0x1

    const-string v10, "Temporarily Unavailable"

    move-object v5, v0

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 26
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const-string v12, "BUSY_HERE"

    const/4 v13, 0x5

    const/16 v14, 0x1e6

    const/4 v15, -0x1

    const-string v16, "Busy Here"

    move-object v11, v0

    invoke-direct/range {v11 .. v16}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 28
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const-string v5, "FORBIDDEN"

    const/4 v6, 0x6

    const/16 v7, 0x193

    const/16 v8, 0x7f

    const-string v9, "Service not authorised"

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->FORBIDDEN:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 30
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const-string v11, "CHATBOT_PROFILE_RETRIEVAL_FAIL"

    const/4 v12, 0x7

    const/16 v13, 0x190

    const/4 v14, -0x1

    const-string v15, "Bad request"

    move-object v10, v0

    invoke-direct/range {v10 .. v15}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->CHATBOT_PROFILE_RETRIEVAL_FAIL:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v4, 0x8

    const-string v5, "TOO_MANY_PARTICIPANTS"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->TOO_MANY_PARTICIPANTS:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v5, 0x9

    const-string v6, "ISFOCUS_ALREADY_ASSIGNED"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->ISFOCUS_ALREADY_ASSIGNED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v6, 0xa

    const-string v7, "ANONYMITY_NOT_ALLOWED"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->ANONYMITY_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 50
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v7, 0xb

    const-string v8, "FUNCTION_NOT_ALLOWED"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->FUNCTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 51
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const-string v10, "SESSION_DOES_NOT_EXIST"

    const/16 v11, 0xc

    const/16 v12, 0x1e1

    const/4 v13, -0x1

    const-string v14, ""

    move-object v9, v0

    invoke-direct/range {v9 .. v14}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 52
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v8, 0xd

    const-string v9, "NO_MESSAGES"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->NO_MESSAGES:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 53
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v9, 0xe

    const-string v10, "SERVICE_NOT_AUTHORISED"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 54
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v10, 0xf

    const-string v11, "NO_DESTINATIONS"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->NO_DESTINATIONS:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 55
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v11, 0x10

    const-string v12, "VERSION_NOT_SUPPORTED"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 56
    new-instance v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v12, 0x11

    const-string v13, "SIZE_EXCEEDED"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/im/ImSessionRejectReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->SIZE_EXCEEDED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    .line 14
    const/16 v0, 0x12

    new-array v0, v0, [Lcom/sec/internal/ims/im/ImSessionRejectReason;

    sget-object v13, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v13, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->INVOLUNTARILY:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v13, 0x1

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->GC_FORCE_CLOSE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->BUSY_HERE:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->FORBIDDEN:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->CHATBOT_PROFILE_RETRIEVAL_FAIL:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->TOO_MANY_PARTICIPANTS:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->ISFOCUS_ALREADY_ASSIGNED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->ANONYMITY_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->FUNCTION_NOT_ALLOWED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->SESSION_DOES_NOT_EXIST:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->NO_MESSAGES:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->NO_DESTINATIONS:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/im/ImSessionRejectReason;->SIZE_EXCEEDED:Lcom/sec/internal/ims/im/ImSessionRejectReason;

    aput-object v1, v0, v12

    sput-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->$VALUES:[Lcom/sec/internal/ims/im/ImSessionRejectReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 63
    const/16 p1, 0x25b

    iput p1, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mSipCode:I

    .line 64
    const/4 p1, -0x1

    iput p1, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mWarningCode:I

    .line 65
    const-string p1, ""

    iput-object p1, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mWarningText:Ljava/lang/String;

    .line 66
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIILjava/lang/String;)V
    .locals 0
    .param p3, "sipCode"    # I
    .param p4, "warningCode"    # I
    .param p5, "warningText"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 68
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 69
    iput p3, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mSipCode:I

    .line 70
    iput p4, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mWarningCode:I

    .line 71
    iput-object p5, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mWarningText:Ljava/lang/String;

    .line 72
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSessionRejectReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 14
    const-class v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/ImSessionRejectReason;
    .locals 1

    .line 14
    sget-object v0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->$VALUES:[Lcom/sec/internal/ims/im/ImSessionRejectReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/ImSessionRejectReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/ImSessionRejectReason;

    return-object v0
.end method


# virtual methods
.method public getSipCode()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mSipCode:I

    return v0
.end method

.method public getWarningCode()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mWarningCode:I

    return v0
.end method

.method public getWarningText()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImSessionRejectReason;->mWarningText:Ljava/lang/String;

    return-object v0
.end method
