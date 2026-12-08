.class public final enum Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;
.super Ljava/lang/Enum;
.source "XdmDownloadContactsProgressEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

.field public static final enum COMPLETED:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 12
    new-instance v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    const/4 v1, 0x0

    const-string v2, "COMPLETED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    .line 11
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    sget-object v2, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->COMPLETED:Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    aput-object v2, v0, v1

    sput-object v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->$VALUES:[Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 11
    const-class v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;
    .locals 1

    .line 11
    sget-object v0, Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->$VALUES:[Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/xdm/event/XdmDownloadContactsProgressEvent$State;

    return-object v0
.end method
