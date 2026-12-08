.class public final enum Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;
.super Ljava/lang/Enum;
.source "IWorkingStatusProvisionListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WorkingStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum BUFFERDB_CLEAN:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum DEFAULT_MSGAPP_CHGTO_NATIVE:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum MAILBOX_MIGRATION_RESET:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum NET_WORK_STATUS_CHANGED:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum OMA_PROVISION_FAILED:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum PROVISION_SUCCESS:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum RESTART_SERVICE:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

.field public static final enum SEND_TOCLOUD_UNSYNC:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 33
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v1, 0x0

    const-string v2, "PROVISION_SUCCESS"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->PROVISION_SUCCESS:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 34
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v2, 0x1

    const-string v3, "OMA_PROVISION_FAILED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->OMA_PROVISION_FAILED:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 35
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v3, 0x2

    const-string v4, "SEND_TOCLOUD_UNSYNC"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->SEND_TOCLOUD_UNSYNC:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 36
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v4, 0x3

    const-string v5, "NET_WORK_STATUS_CHANGED"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->NET_WORK_STATUS_CHANGED:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 37
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v5, 0x4

    const-string v6, "DEFAULT_MSGAPP_CHGTO_NATIVE"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->DEFAULT_MSGAPP_CHGTO_NATIVE:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 38
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v6, 0x5

    const-string v7, "RESTART_SERVICE"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->RESTART_SERVICE:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 39
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v7, 0x6

    const-string v8, "BUFFERDB_CLEAN"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->BUFFERDB_CLEAN:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 40
    new-instance v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    const/4 v8, 0x7

    const-string v9, "MAILBOX_MIGRATION_RESET"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->MAILBOX_MIGRATION_RESET:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    .line 32
    const/16 v0, 0x8

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    sget-object v9, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->PROVISION_SUCCESS:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v9, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->OMA_PROVISION_FAILED:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->SEND_TOCLOUD_UNSYNC:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->NET_WORK_STATUS_CHANGED:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->DEFAULT_MSGAPP_CHGTO_NATIVE:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->RESTART_SERVICE:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->BUFFERDB_CLEAN:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->MAILBOX_MIGRATION_RESET:Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    aput-object v1, v0, v8

    sput-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->$VALUES:[Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 32
    const-class v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;
    .locals 1

    .line 32
    sget-object v0, Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->$VALUES:[Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/interfaces/IWorkingStatusProvisionListener$WorkingStatus;

    return-object v0
.end method
