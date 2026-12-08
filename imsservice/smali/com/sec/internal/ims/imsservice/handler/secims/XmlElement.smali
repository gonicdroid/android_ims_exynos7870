.class public Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
.super Ljava/lang/Object;
.source "XmlElement.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;
    }
.end annotation


# instance fields
.field public mAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;",
            ">;"
        }
    .end annotation
.end field

.field public mChildElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;"
        }
    .end annotation
.end field

.field public mName:Ljava/lang/String;

.field public mNamespace:Ljava/lang/String;

.field public mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    .line 98
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    .line 99
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    .line 102
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 105
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;-><init>(Ljava/lang/String;)V

    .line 106
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    .line 107
    return-void
.end method


# virtual methods
.method public addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 120
    if-eqz p2, :cond_0

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;

    invoke-direct {v1, p1, p2}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_0
    return-object p0
.end method

.method public addAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "ns"    # Ljava/lang/String;

    .line 127
    if-eqz p2, :cond_0

    .line 128
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    new-instance v1, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_0
    return-object p0
.end method

.method public addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 1
    .param p1, "element"    # Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 134
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    return-object p0
.end method

.method public addChildElements(Ljava/util/List;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;",
            ">;)",
            "Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;"
        }
    .end annotation

    .line 139
    .local p1, "elements":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 140
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 161
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 162
    return v0

    .line 164
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 165
    return v1

    .line 167
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 168
    return v1

    .line 170
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 171
    .local v2, "other":Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    if-nez v3, :cond_3

    .line 172
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 173
    return v1

    .line 175
    :cond_3
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 176
    return v1

    .line 179
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    if-nez v3, :cond_5

    .line 180
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    if-eqz v3, :cond_6

    .line 181
    return v1

    .line 183
    :cond_5
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 184
    return v1

    .line 187
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_7

    .line 188
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 189
    return v1

    .line 191
    :cond_7
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 192
    return v1

    .line 195
    :cond_8
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    if-nez v3, :cond_9

    .line 196
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    if-eqz v3, :cond_a

    .line 197
    return v1

    .line 199
    :cond_9
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 200
    return v1

    .line 203
    :cond_a
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    if-nez v3, :cond_b

    .line 204
    iget-object v3, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    if-eqz v3, :cond_c

    .line 205
    return v1

    .line 207
    :cond_b
    iget-object v4, v2, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 208
    return v1

    .line 211
    :cond_c
    return v0
.end method

.method public hashCode()I
    .locals 5

    .line 149
    const/16 v0, 0x1f

    .line 150
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 151
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mName:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 152
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v1, v3

    .line 153
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v2, v3

    .line 154
    .end local v1    # "result":I
    .restart local v2    # "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mAttributes:Ljava/util/List;

    if-nez v3, :cond_3

    move v3, v4

    goto :goto_3

    :cond_3
    invoke-interface {v3}, Ljava/util/List;->hashCode()I

    move-result v3

    :goto_3
    add-int/2addr v1, v3

    .line 155
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mChildElements:Ljava/util/List;

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    invoke-interface {v3}, Ljava/util/List;->hashCode()I

    move-result v4

    :goto_4
    add-int/2addr v2, v4

    .line 156
    .end local v1    # "result":I
    .restart local v2    # "result":I
    return v2
.end method

.method public setNamespace(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 0
    .param p1, "ns"    # Ljava/lang/String;

    .line 115
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mNamespace:Ljava/lang/String;

    .line 116
    return-object p0
.end method

.method public setParent(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 1
    .param p1, "element"    # Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    .line 144
    invoke-virtual {p1, p0}, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->addChildElement(Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;

    move-result-object v0

    return-object v0
.end method

.method public setValue(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 110
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/XmlElement;->mValue:Ljava/lang/String;

    .line 111
    return-object p0
.end method
