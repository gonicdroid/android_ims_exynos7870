.class Lcom/sec/internal/ims/config/ConfigContract$1;
.super Ljava/util/TreeMap;
.source "ConfigContract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ConfigContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/TreeMap<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 1004
    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    .line 1006
    const-string v0, "ap2001"

    const-string v1, "0"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/ConfigContract$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1007
    const-string v0, "ap2002"

    const-string v1, "1"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/ConfigContract$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    const-string v0, "ap2003"

    const-string v1, "2"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/ConfigContract$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1009
    const-string v0, "ap2004"

    const-string v1, "3"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/ConfigContract$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1010
    const-string v0, "ap2005"

    const-string v1, "4"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/ConfigContract$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1011
    return-void
.end method
