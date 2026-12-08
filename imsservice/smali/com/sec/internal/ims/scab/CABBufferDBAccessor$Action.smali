.class public final enum Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
.super Ljava/lang/Enum;
.source "CABBufferDBAccessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Action"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

.field public static final enum ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

.field public static final enum DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

.field public static final enum MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

.field public static final enum UNKNOWN:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1096
    new-instance v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v1, 0x0

    const-string v2, "ADD"

    invoke-direct {v0, v2, v1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 1097
    new-instance v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v2, 0x1

    const-string v3, "DELETE"

    invoke-direct {v0, v3, v2, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 1098
    new-instance v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v3, 0x2

    const-string v4, "MODIFY"

    invoke-direct {v0, v4, v3, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 1099
    new-instance v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v4, 0x3

    const-string v5, "UNKNOWN"

    invoke-direct {v0, v5, v4, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->UNKNOWN:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 1095
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    sget-object v5, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    aput-object v5, v0, v1

    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->UNKNOWN:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    aput-object v1, v0, v4

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->$VALUES:[Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "value"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1103
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1104
    iput p3, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value:I

    .line 1105
    return-void
.end method

.method public static fromValue(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .locals 5
    .param p0, "value"    # I

    .line 1108
    invoke-static {}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->values()[Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 1109
    .local v3, "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    iget v4, v3, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value:I

    if-ne v4, p0, :cond_0

    .line 1110
    return-object v3

    .line 1108
    .end local v3    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1113
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->UNKNOWN:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0
.end method

.method public static fromXdmAction(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .locals 1
    .param p0, "xdmAction"    # I

    .line 1117
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v0

    if-eq p0, v0, :cond_3

    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v0

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 1119
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v0

    if-ne p0, v0, :cond_1

    .line 1120
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0

    .line 1121
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v0

    if-ne p0, v0, :cond_2

    .line 1122
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0

    .line 1124
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->UNKNOWN:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0

    .line 1118
    :cond_3
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 1095
    const-class v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .locals 1

    .line 1095
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->$VALUES:[Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    return-object v0
.end method


# virtual methods
.method public value()I
    .locals 1

    .line 1129
    iget v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value:I

    return v0
.end method
