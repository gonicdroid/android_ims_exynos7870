.class public abstract Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;
.super Lcom/sec/internal/ims/util/StateMachine;
.source "FtMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x404
    name = "FtStateMachine"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/im/FtMessage;


# direct methods
.method protected constructor <init>(Lcom/sec/internal/ims/im/FtMessage;Ljava/lang/String;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/im/FtMessage;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "looper"    # Landroid/os/Looper;

    .line 415
    iput-object p1, p0, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->this$0:Lcom/sec/internal/ims/im/FtMessage;

    .line 416
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 417
    return-void
.end method


# virtual methods
.method protected abstract getState(Ljava/lang/Integer;)Lcom/sec/internal/ims/util/State;
.end method

.method public getState()Ljava/lang/String;
    .locals 1

    .line 420
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    if-nez v0, :cond_0

    .line 421
    const/4 v0, 0x0

    return-object v0

    .line 423
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/FtMessage$FtStateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected abstract getStateId()I
.end method

.method protected abstract initState(Lcom/sec/internal/ims/util/State;)V
.end method
