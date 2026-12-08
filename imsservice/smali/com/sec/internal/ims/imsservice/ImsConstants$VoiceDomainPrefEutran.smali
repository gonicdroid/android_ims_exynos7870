.class public Lcom/sec/internal/ims/imsservice/ImsConstants$VoiceDomainPrefEutran;
.super Ljava/lang/Object;
.source "ImsConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VoiceDomainPrefEutran"
.end annotation


# static fields
.field public static final CsVoiceOnly:I = 0x1

.field public static final CsVoicePref:I = 0x2

.field public static final IMSPsVoiceOnly:I = 0x4

.field public static final IMSPsVoicePref:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 682
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
