.class public final enum Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
.super Ljava/lang/Enum;
.source "MessageBase.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IEnumerationWithId;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/MessageBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MessagingTech"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/im/MessageBase$MessagingTech;",
        ">;",
        "Lcom/sec/internal/ims/util/IEnumerationWithId<",
        "Lcom/sec/internal/ims/im/MessageBase$MessagingTech;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

.field public static final enum NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

.field public static final enum SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

.field public static final enum SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

.field private static final map:Lcom/sec/internal/ims/util/ReverseEnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/ReverseEnumMap<",
            "Lcom/sec/internal/ims/im/MessageBase$MessagingTech;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1147
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    const/4 v1, 0x0

    const-string v2, "NORMAL"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1148
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    const/4 v2, 0x1

    const-string v3, "SLM_PAGER_MODE"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1149
    new-instance v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    const/4 v3, 0x2

    const-string v4, "SLM_LARGE_MODE"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1146
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1152
    new-instance v0, Lcom/sec/internal/ims/util/ReverseEnumMap;

    const-class v1, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ReverseEnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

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

    .line 1155
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1156
    iput p3, p0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->id:I

    .line 1157
    return-void
.end method

.method public static fromId(I)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .locals 3
    .param p0, "id"    # I

    .line 1170
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1172
    .local v0, "type":Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->map:Lcom/sec/internal/ims/util/ReverseEnumMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/ReverseEnumMap;->get(Ljava/lang/Integer;)Ljava/lang/Enum;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 1175
    goto :goto_0

    .line 1173
    :catch_0
    move-exception v1

    .line 1174
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 1176
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1146
    const-class v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .locals 1

    .line 1146
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->$VALUES:[Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    return-object v0
.end method


# virtual methods
.method public getFromId(I)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .locals 1
    .param p1, "id"    # I

    .line 1166
    invoke-static {p1}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getFromId(I)Ljava/lang/Enum;
    .locals 0

    .line 1146
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->getFromId(I)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object p1

    return-object p1
.end method

.method public getId()I
    .locals 1

    .line 1161
    iget v0, p0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->id:I

    return v0
.end method
