.class Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
.super Ljava/lang/Object;
.source "JanskyAccountManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "JanskyLine"
.end annotation


# instance fields
.field id:J

.field isNative:Z

.field msisdn:Ljava/lang/String;

.field token:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
