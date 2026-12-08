.class public Lcom/sec/internal/ims/ss/CallBarringData;
.super Ljava/lang/Object;
.source "CallBarringData.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    }
.end annotation


# instance fields
.field active:Z

.field password:Ljava/lang/String;

.field rules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ss/CallBarringData$Rule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    .line 28
    return-void
.end method

.method public static makeRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .locals 3
    .param p0, "condition"    # I
    .param p1, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 47
    new-instance v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/CallBarringData$Rule;-><init>()V

    .line 48
    .local v0, "temp":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    new-instance v1, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 49
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput p0, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 50
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 51
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 52
    iput-boolean v2, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    .line 53
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 54
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    return-object v0
.end method


# virtual methods
.method public final clone()Lcom/sec/internal/ims/ss/CallBarringData;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 130
    new-instance v0, Lcom/sec/internal/ims/ss/CallBarringData;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/CallBarringData;-><init>()V

    .line 131
    .local v0, "clone":Lcom/sec/internal/ims/ss/CallBarringData;
    iget-boolean v1, p0, Lcom/sec/internal/ims/ss/CallBarringData;->active:Z

    iput-boolean v1, v0, Lcom/sec/internal/ims/ss/CallBarringData;->active:Z

    .line 133
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 134
    .local v2, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/ss/CallBarringData;->copyRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V

    .line 135
    .end local v2    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    goto :goto_0

    .line 137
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
    invoke-virtual {p0}, Lcom/sec/internal/ims/ss/CallBarringData;->clone()Lcom/sec/internal/ims/ss/CallBarringData;

    move-result-object v0

    return-object v0
.end method

.method public copyRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V
    .locals 5
    .param p1, "rule"    # Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/CallBarringData$Rule;-><init>()V

    .line 74
    .local v0, "temp":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->ruleId:Ljava/lang/String;

    .line 75
    new-instance v1, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v1}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 76
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->condition:I

    .line 77
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-boolean v2, v2, Lcom/sec/internal/ims/ss/Condition;->state:Z

    iput-boolean v2, v1, Lcom/sec/internal/ims/ss/Condition;->state:Z

    .line 78
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->action:I

    iput v2, v1, Lcom/sec/internal/ims/ss/Condition;->action:I

    .line 79
    iget-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 80
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/MEDIA;

    .line 81
    .local v2, "media":Lcom/sec/internal/ims/ss/MEDIA;
    iget-object v3, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    .end local v2    # "media":Lcom/sec/internal/ims/ss/MEDIA;
    goto :goto_0

    .line 83
    :cond_0
    iget-boolean v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    iput-boolean v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->allow:Z

    .line 84
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    .line 85
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 86
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 87
    .local v2, "str":Ljava/lang/String;
    iget-object v3, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    .end local v2    # "str":Ljava/lang/String;
    goto :goto_1

    .line 91
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    if-eqz v1, :cond_2

    .line 92
    iget-object v1, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/ActionElm;

    .line 93
    .local v2, "elm":Lcom/sec/internal/ims/ss/ActionElm;
    iget-object v3, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    .end local v2    # "elm":Lcom/sec/internal/ims/ss/ActionElm;
    goto :goto_2

    .line 97
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 98
    .local v2, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v3, v3, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v4, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v4, v4, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v3, v4, :cond_3

    iget-object v3, v2, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v4, v0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v4, v4, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 99
    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 100
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 101
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    return-void

    .line 104
    .end local v2    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_3
    goto :goto_3

    .line 105
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    return-void
.end method

.method public getRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    .locals 3
    .param p1, "condition"    # I
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 33
    .local v1, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 34
    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 35
    return-object v1

    .line 37
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_0
    goto :goto_0

    .line 41
    :cond_1
    invoke-static {p1, p2}, Lcom/sec/internal/ims/ss/CallBarringData;->makeRule(ILcom/sec/internal/ims/ss/MEDIA;)Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    move-result-object v0

    .line 43
    .local v0, "temp":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    return-object v0
.end method

.method public isExist(I)Z
    .locals 3
    .param p1, "condition"    # I

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 121
    .local v1, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, p1, :cond_0

    .line 122
    const/4 v0, 0x1

    return v0

    .line 124
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_0
    goto :goto_0

    .line 125
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isExist(ILcom/sec/internal/ims/ss/MEDIA;)Z
    .locals 3
    .param p1, "condition"    # I
    .param p2, "media"    # Lcom/sec/internal/ims/ss/MEDIA;

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 110
    .local v1, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 111
    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 112
    const/4 v0, 0x1

    return v0

    .line 114
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_0
    goto :goto_0

    .line 116
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public setRule(Lcom/sec/internal/ims/ss/CallBarringData$Rule;)V
    .locals 4
    .param p1, "remote"    # Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;

    .line 61
    .local v1, "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v2, v2, Lcom/sec/internal/ims/ss/Condition;->condition:I

    iget-object v3, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget v3, v3, Lcom/sec/internal/ims/ss/Condition;->condition:I

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v2, v2, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    iget-object v3, p1, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    iget-object v3, v3, Lcom/sec/internal/ims/ss/Condition;->media:Ljava/util/List;

    .line 62
    invoke-interface {v2, v3}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 64
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    return-void

    .line 67
    .end local v1    # "r":Lcom/sec/internal/ims/ss/CallBarringData$Rule;
    :cond_0
    goto :goto_0

    .line 69
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData;->rules:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    return-void
.end method
