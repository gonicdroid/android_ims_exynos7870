.class Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;
.super Ljava/util/TreeMap;
.source "XmlParserAdapterMultipleServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer;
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

    .line 52
    invoke-direct {p0}, Ljava/util/TreeMap;-><init>()V

    .line 54
    const-string v0, "ap2001"

    const-string v1, "0"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    const-string v0, "ap2002"

    const-string v1, "1"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    const-string v0, "ap2003"

    const-string v1, "2"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    const-string v0, "ap2004"

    const-string v1, "3"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    const-string v0, "ap2005"

    const-string v1, "4"

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapterMultipleServer$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    return-void
.end method
