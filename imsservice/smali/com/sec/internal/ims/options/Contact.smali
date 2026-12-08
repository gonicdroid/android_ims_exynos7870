.class public Lcom/sec/internal/ims/options/Contact;
.super Ljava/lang/Object;
.source "Contact.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/Contact$ContactNumber;
    }
.end annotation


# instance fields
.field private mContactId:Ljava/lang/String;

.field private mContactNumberList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/options/Contact$ContactNumber;",
            ">;"
        }
    .end annotation
.end field

.field private mContactNumberListLock:Ljava/lang/Object;

.field private mName:Ljava/lang/String;

.field private mRawContactId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "rawId"    # Ljava/lang/String;

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mName:Ljava/lang/String;

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberListLock:Ljava/lang/Object;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberList:Ljava/util/ArrayList;

    .line 48
    iput-object p1, p0, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    .line 50
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 123
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 124
    return v0

    .line 126
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 127
    return v1

    .line 129
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 130
    return v1

    .line 132
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/options/Contact;

    .line 133
    .local v2, "other":Lcom/sec/internal/ims/options/Contact;
    iget-object v3, p0, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    if-nez v3, :cond_3

    .line 134
    iget-object v3, v2, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 135
    return v1

    .line 137
    :cond_3
    iget-object v4, v2, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 138
    return v1

    .line 140
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    if-nez v3, :cond_5

    .line 141
    iget-object v3, v2, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    if-eqz v3, :cond_6

    .line 142
    return v1

    .line 144
    :cond_5
    iget-object v4, v2, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 145
    return v1

    .line 147
    :cond_6
    return v0
.end method

.method public getContactNumberList()Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/ims/options/Contact$ContactNumber;",
            ">;"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberListLock:Ljava/lang/Object;

    monitor-enter v0

    .line 108
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    monitor-exit v0

    return-object v1

    .line 109
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getRawId()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 5

    .line 114
    const/16 v0, 0x1f

    .line 115
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 116
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 117
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/options/Contact;->mRawContactId:Ljava/lang/String;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    :goto_1
    add-int/2addr v1, v4

    .line 118
    .end local v2    # "result":I
    .restart local v1    # "result":I
    return v1
.end method

.method public insertContactNumberIntoList(Lcom/sec/internal/ims/options/Contact$ContactNumber;)V
    .locals 5
    .param p1, "c"    # Lcom/sec/internal/ims/options/Contact$ContactNumber;

    .line 87
    iget-object v0, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberListLock:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/Contact$ContactNumber;

    .line 90
    .local v2, "cn":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    invoke-virtual {v2}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNumber()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNumber()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    .line 91
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    .line 93
    .end local v2    # "cn":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    :cond_0
    goto :goto_0

    .line 94
    :cond_1
    :try_start_2
    iget-object v1, p0, Lcom/sec/internal/ims/options/Contact;->mContactNumberList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 97
    goto :goto_1

    .line 98
    :catchall_0
    move-exception v1

    goto :goto_2

    .line 95
    :catch_0
    move-exception v1

    .line 96
    .local v1, "e":Ljava/lang/NullPointerException;
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 98
    .end local v1    # "e":Ljava/lang/NullPointerException;
    :goto_1
    monitor-exit v0

    .line 99
    return-void

    .line 98
    :goto_2
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0
    .param p1, "id"    # Ljava/lang/String;

    .line 60
    iput-object p1, p0, Lcom/sec/internal/ims/options/Contact;->mContactId:Ljava/lang/String;

    .line 61
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;

    .line 71
    iput-object p1, p0, Lcom/sec/internal/ims/options/Contact;->mName:Ljava/lang/String;

    .line 72
    return-void
.end method
