.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Z

.field private final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-boolean p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;->f$1:Z

    iput p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-boolean v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;->f$1:Z

    iget v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$TzUpw7ykM1ZvBLyLg2y7mQEbPBE;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/im/ImModule;->lambda$notifyOngoingFtEvent$43$ImModule(ZI)V

    return-void
.end method
