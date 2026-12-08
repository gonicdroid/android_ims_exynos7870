.class public Lcom/sec/internal/ims/util/os/ImsCscFeature;
.super Ljava/lang/Object;
.source "ImsCscFeature.java"


# static fields
.field private static volatile sInstance:Lcom/sec/internal/ims/util/os/ImsCscFeature;


# instance fields
.field private mCscFeature:Lcom/samsung/android/feature/SemCscFeature;

.field private mFeatureList:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mFeatureList_2:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    .line 24
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    .line 30
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mCscFeature:Lcom/samsung/android/feature/SemCscFeature;

    .line 31
    return-void
.end method

.method public static getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;
    .locals 2

    .line 34
    sget-object v0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->sInstance:Lcom/sec/internal/ims/util/os/ImsCscFeature;

    if-nez v0, :cond_1

    .line 35
    const-class v0, Lcom/sec/internal/ims/util/os/ImsCscFeature;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/os/ImsCscFeature;->sInstance:Lcom/sec/internal/ims/util/os/ImsCscFeature;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Lcom/sec/internal/ims/util/os/ImsCscFeature;

    invoke-direct {v1}, Lcom/sec/internal/ims/util/os/ImsCscFeature;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/util/os/ImsCscFeature;->sInstance:Lcom/sec/internal/ims/util/os/ImsCscFeature;

    .line 39
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 41
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->sInstance:Lcom/sec/internal/ims/util/os/ImsCscFeature;

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 139
    return-void
.end method

.method public clear(I)V
    .locals 1
    .param p1, "slotId"    # I

    .line 142
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 143
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->clear()V

    .line 144
    return-void

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 147
    return-void
.end method

.method public getBoolean(ILjava/lang/String;)Z
    .locals 2
    .param p1, "slotId"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 96
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 97
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0, p2}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0, p2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 103
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mCscFeature:Lcom/samsung/android/feature/SemCscFeature;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getBoolean(Ljava/lang/String;)Z
    .locals 2
    .param p1, "tag"    # Ljava/lang/String;

    .line 88
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 91
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mCscFeature:Lcom/samsung/android/feature/SemCscFeature;

    invoke-virtual {v0, p1}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public getString(ILjava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "slotId"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 66
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 67
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0, p2}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0, p2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .local v0, "ret":Ljava/lang/String;
    goto :goto_0

    .line 73
    .end local v0    # "ret":Ljava/lang/String;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mCscFeature:Lcom/samsung/android/feature/SemCscFeature;

    invoke-virtual {v0, p1, p2}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 75
    .restart local v0    # "ret":Ljava/lang/String;
    :goto_0
    return-object v0
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "tag"    # Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .local v0, "ret":Ljava/lang/String;
    goto :goto_0

    .line 59
    .end local v0    # "ret":Ljava/lang/String;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mCscFeature:Lcom/samsung/android/feature/SemCscFeature;

    invoke-virtual {v0, p1}, Lcom/samsung/android/feature/SemCscFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    .restart local v0    # "ret":Ljava/lang/String;
    :goto_0
    return-object v0
.end method

.method public put(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "slotId"    # I
    .param p2, "tag"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .line 118
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 119
    invoke-virtual {p0, p2, p3}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    return-void

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0, p2, p3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    return-void
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0, p1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    return-void
.end method

.method public remove(ILjava/lang/String;)V
    .locals 1
    .param p1, "slotId"    # I
    .param p2, "tag"    # Ljava/lang/String;

    .line 130
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 131
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->remove(Ljava/lang/String;)V

    .line 132
    return-void

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList_2:Ljava/util/Hashtable;

    invoke-virtual {v0, p2}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    return-void
.end method

.method public remove(Ljava/lang/String;)V
    .locals 1
    .param p1, "tag"    # Ljava/lang/String;

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/util/os/ImsCscFeature;->mFeatureList:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    return-void
.end method
