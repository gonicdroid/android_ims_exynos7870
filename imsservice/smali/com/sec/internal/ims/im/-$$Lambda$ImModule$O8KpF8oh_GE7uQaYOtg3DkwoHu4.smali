.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Z

.field private final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;Ljava/lang/String;ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iput-object p2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$2:Z

    iput p4, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$0:Lcom/sec/internal/ims/im/ImModule;

    iget-object v1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$2:Z

    iget v3, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$O8KpF8oh_GE7uQaYOtg3DkwoHu4;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImModule;->lambda$sendComposingNotification$19$ImModule(Ljava/lang/String;ZI)V

    return-void
.end method
