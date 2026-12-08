.class public Lcom/sec/internal/ims/aec/AECNamespace$NotifAction;
.super Ljava/lang/Object;
.source "AECNamespace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECNamespace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NotifAction"
.end annotation


# static fields
.field public static final PUSH_NOTIF_DISABLED:I = 0x0

.field public static final PUSH_NOTIF_FCM:I = 0x2

.field public static final PUSH_NOTIF_GCM:I = 0x1

.field public static final PUSH_NOTIF_WNS:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
