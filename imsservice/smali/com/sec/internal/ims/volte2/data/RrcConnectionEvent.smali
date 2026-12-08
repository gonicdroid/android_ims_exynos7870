.class public Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;
.super Ljava/lang/Object;
.source "RrcConnectionEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;
    }
.end annotation


# instance fields
.field mEvent:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;)V
    .locals 0
    .param p1, "event"    # Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;->mEvent:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    .line 13
    return-void
.end method


# virtual methods
.method public getEvent()Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent;->mEvent:Lcom/sec/internal/ims/volte2/data/RrcConnectionEvent$RrcEvent;

    return-object v0
.end method
