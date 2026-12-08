.class public final enum Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
.super Ljava/lang/Enum;
.source "RegisterTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegisterTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RegisterTaskState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum RESOLVED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

.field public static final enum RESOLVING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 26
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v1, 0x0

    const-string v2, "IDLE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v2, 0x1

    const-string v3, "CONFIGURING"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x2

    const-string v4, "CONFIGURED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v4, 0x3

    const-string v5, "CONNECTING"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v5, 0x4

    const-string v6, "CONNECTED"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v6, 0x5

    const-string v7, "RESOLVING"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->RESOLVING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v7, 0x6

    const-string v8, "RESOLVED"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->RESOLVED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v8, 0x7

    const-string v9, "REGISTERING"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    .line 27
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/16 v9, 0x8

    const-string v10, "REGISTERED"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/16 v10, 0x9

    const-string v11, "DEREGISTERING"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/16 v11, 0xa

    const-string v12, "EMERGENCY"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    .line 25
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v12, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v12, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->RESOLVING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->RESOLVED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->EMERGENCY:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v1, v0, v11

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->$VALUES:[Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 25
    const-class v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;
    .locals 1

    .line 25
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->$VALUES:[Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    return-object v0
.end method
