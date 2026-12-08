.class public Lcom/sec/internal/ims/aec/AECNamespace$AccessForEntitlement;
.super Ljava/lang/Object;
.source "AECNamespace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECNamespace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AccessForEntitlement"
.end annotation


# static fields
.field public static final ANY_ACCESS:I = 0x0

.field public static final PS_ONLY:I = 0x1

.field public static final PS_PREFERRED:I = 0x3

.field public static final WIFI_ONLY:I = 0x2

.field public static final WIFI_PREFERRED:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
