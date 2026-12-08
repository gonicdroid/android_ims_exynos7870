.class public Lcom/sec/internal/ims/entitlement/util/XmlElement;
.super Ljava/lang/Object;
.source "XmlElement.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;
    }
.end annotation


# instance fields
.field public mAttributes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;",
            ">;"
        }
    .end annotation
.end field

.field public mChildElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/entitlement/util/XmlElement;",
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

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mName:Ljava/lang/String;

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mValue:Ljava/lang/String;

    .line 88
    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mNamespace:Ljava/lang/String;

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mAttributes:Ljava/util/List;

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mChildElements:Ljava/util/List;

    .line 91
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 94
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/entitlement/util/XmlElement;-><init>(Ljava/lang/String;)V

    .line 95
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mValue:Ljava/lang/String;

    .line 96
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "ns"    # Ljava/lang/String;

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/entitlement/util/XmlElement;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iput-object p3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mNamespace:Ljava/lang/String;

    .line 101
    return-void
.end method


# virtual methods
.method public addAttribute(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/entitlement/util/XmlElement;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 111
    if-eqz p2, :cond_0

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mAttributes:Ljava/util/List;

    new-instance v1, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;

    invoke-direct {v1, p1, p2}, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    :cond_0
    return-object p0
.end method

.method public addChildElement(Lcom/sec/internal/ims/entitlement/util/XmlElement;)Lcom/sec/internal/ims/entitlement/util/XmlElement;
    .locals 1
    .param p1, "element"    # Lcom/sec/internal/ims/entitlement/util/XmlElement;

    .line 123
    iget-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 141
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 142
    return v0

    .line 144
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 145
    return v1

    .line 147
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 148
    return v1

    .line 150
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;

    .line 151
    .local v2, "other":Lcom/sec/internal/ims/entitlement/util/XmlElement;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mName:Ljava/lang/String;

    if-nez v3, :cond_3

    .line 152
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 153
    return v1

    .line 155
    :cond_3
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 156
    return v1

    .line 159
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mValue:Ljava/lang/String;

    if-nez v3, :cond_5

    .line 160
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mValue:Ljava/lang/String;

    if-eqz v3, :cond_6

    .line 161
    return v1

    .line 163
    :cond_5
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mValue:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 164
    return v1

    .line 167
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_7

    .line 168
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mNamespace:Ljava/lang/String;

    if-eqz v3, :cond_8

    .line 169
    return v1

    .line 171
    :cond_7
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mNamespace:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 172
    return v1

    .line 175
    :cond_8
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mAttributes:Ljava/util/List;

    if-nez v3, :cond_9

    .line 176
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mAttributes:Ljava/util/List;

    if-eqz v3, :cond_a

    .line 177
    return v1

    .line 179
    :cond_9
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mAttributes:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 180
    return v1

    .line 183
    :cond_a
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mChildElements:Ljava/util/List;

    if-nez v3, :cond_c

    .line 184
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mChildElements:Ljava/util/List;

    if-nez v3, :cond_b

    goto :goto_0

    :cond_b
    move v0, v1

    :goto_0
    return v0

    .line 185
    :cond_c
    iget-object v0, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mChildElements:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 5

    .line 129
    const/16 v0, 0x1f

    .line 130
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 131
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mName:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 132
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mValue:Ljava/lang/String;

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v1, v3

    .line 133
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v2, v3

    .line 134
    .end local v1    # "result":I
    .restart local v2    # "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mAttributes:Ljava/util/List;

    if-nez v3, :cond_3

    move v3, v4

    goto :goto_3

    :cond_3
    invoke-interface {v3}, Ljava/util/List;->hashCode()I

    move-result v3

    :goto_3
    add-int/2addr v1, v3

    .line 135
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement;->mChildElements:Ljava/util/List;

    if-nez v3, :cond_4

    goto :goto_4

    :cond_4
    invoke-interface {v3}, Ljava/util/List;->hashCode()I

    move-result v4

    :goto_4
    add-int/2addr v2, v4

    .line 136
    .end local v1    # "result":I
    .restart local v2    # "result":I
    return v2
.end method
