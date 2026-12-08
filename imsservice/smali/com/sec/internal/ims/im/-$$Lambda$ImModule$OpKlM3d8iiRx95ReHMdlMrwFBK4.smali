.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Ljava/util/List;

.field private final synthetic f$2:I

.field private final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Ljava/util/List;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$1:Ljava/util/List;

    iput p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$2:I

    iput-object p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$1:Ljava/util/List;

    iget v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$2:I

    iget-object v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$OpKlM3d8iiRx95ReHMdlMrwFBK4;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->lambda$processRejoinGCSession$33$ImModule(Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method
