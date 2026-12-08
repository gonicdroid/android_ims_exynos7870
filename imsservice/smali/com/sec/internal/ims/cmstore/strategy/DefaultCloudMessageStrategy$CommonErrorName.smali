.class public Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy$CommonErrorName;
.super Ljava/lang/Object;
.source "DefaultCloudMessageStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/strategy/DefaultCloudMessageStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommonErrorName"
.end annotation


# static fields
.field public static final DEFAULT_ERROR_TYPE:Ljava/lang/String; = "default_error_type"

.field public static final RETRY_HEADER:Ljava/lang/String; = "retry_header"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
