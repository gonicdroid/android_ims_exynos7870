.class public Lcom/sec/internal/ims/ss/CallForwardingData;
.super Ljava/lang/Object;
.source "CallForwardingData.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    }
.end annotation


# instance fields
.field active:Z

.field replyTimer:I

.field rules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ss/CallForwardingData$Rule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    .line 29
    return-void
.end method

.method public static makeRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .locals 3
    .param p0, "condition"    # I
    .param p1, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;-><init>()V

    .line 48
    .local v0, "temp":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    new-instance v1, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 49
    new-instance v1, Lcom/sec/internal/ims/ss/ForwardTo;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/ForwardTo;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    .line 50
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput p0, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 51
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 52
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 53
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 54
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    return-object v0
.end method


# virtual methods
.method public final clone()Lcom/sec/internal/ims/ss/CallForwardingData;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 124
    new-instance v0, Lcom/sec/internal/ims/ss/CallForwardingData;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/CallForwardingData;-><init>()V

    .line 125
    .local v0, "clone":Lcom/sec/internal/ims/ss/CallForwardingData;
    iget-boolean v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->active:Z

    iput-boolean v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData;->active:Z

    .line 126
    iget v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    iput v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData;->replyTimer:I

    .line 128
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 129
    .local v2, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/ss/CallForwardingData;->copyRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V

    .line 130
    .end local v2    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    goto :goto_0

    .line 132
    :cond_0
    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 6
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/CallForwardingData;->clone()Lcom/sec/internal/ims/ss/CallForwardingData;

    move-result-object v0

    return-object v0
.end method

.method public copyRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V
    .locals 5
    .param p1, "rule"    # Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;-><init>()V

    .line 74
    .local v0, "temp":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->ruleId:Ljava/lang/String;

    .line 75
    new-instance v1, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 77
    new-instance v1, Lcom/sec/internal/ims/ss/ForwardTo;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/ForwardTo;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    .line 78
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    iput-object v2, v1, Lcom/sec/internal/ims/ss/ForwardTo;->target:Ljava/lang/String;

    .line 79
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/ForwardElm;

    .line 80
    .local v2, "elm":Lcom/sec/internal/ims/ss/ForwardElm;
    iget-object v3, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/ForwardTo;->fwdElm:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    .end local v2    # "elm":Lcom/sec/internal/ims/ss/ForwardElm;
    goto :goto_0

    .line 83
    :cond_0
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 84
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    iput-boolean v2, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 85
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->action:I

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 86
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 87
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/MEDIA;

    .line 88
    .local v2, "media":Lcom/sec/internal/ims/ss/MEDIA;
    iget-object v3, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    .end local v2    # "media":Lcom/sec/internal/ims/ss/MEDIA;
    goto :goto_1

    .line 91
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 92
    .local v2, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v3, v3, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v4, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v4, v4, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v3, v4, :cond_2

    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v4, v0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 93
    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 94
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 95
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    return-void

    .line 98
    .end local v2    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_2
    goto :goto_2

    .line 99
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    return-void
.end method

.method public getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    .locals 3
    .param p1, "condition"    # I
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 33
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 34
    .local v1, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 35
    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 36
    return-object v1

    .line 38
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_0
    goto :goto_0

    .line 41
    :cond_1
    invoke-static {p1, p2}, Lcom/sec/internal/ims/ss/CallForwardingData;->makeRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    move-result-object v0

    .line 43
    .local v0, "temp":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    return-object v0
.end method

.method public isExist(I)Z
    .locals 3
    .param p1, "condition"    # I

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 115
    .local v1, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, p1, :cond_0

    .line 116
    const/4 v0, 0x1

    return v0

    .line 118
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_0
    goto :goto_0

    .line 119
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z
    .locals 3
    .param p1, "condition"    # I
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 104
    .local v1, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 105
    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 106
    const/4 v0, 0x1

    return v0

    .line 108
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_0
    goto :goto_0

    .line 110
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public setRule(Lcom/sec/internal/ims/ss/CallForwardingData$Rule;)V
    .locals 4
    .param p1, "remote"    # Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;

    .line 61
    .local v1, "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v3, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v3, v3, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v3, p1, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 62
    invoke-interface {v2, v3}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 64
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    return-void

    .line 67
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
    :cond_0
    goto :goto_0

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData;->rules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    return-void
.end method
