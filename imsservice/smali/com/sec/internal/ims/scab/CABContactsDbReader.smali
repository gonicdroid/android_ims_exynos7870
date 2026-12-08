.class Lcom/sec/internal/ims/scab/CABContactsDbReader;
.super Ljava/lang/Object;
.source "CABContactsDbReader.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 85
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lcom/sec/internal/ims/scab/CABContactsDbReader;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABContactsDbReader;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABContactsDbReader;->mContext:Landroid/content/Context;

    .line 39
    return-void
.end method

.method private getAddressType(I)Ljava/lang/String;
    .locals 1
    .param p1, "type"    # I

    .line 140
    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 146
    const-string v0, "Other"

    return-object v0

    .line 144
    :cond_0
    const-string v0, "Work"

    return-object v0

    .line 142
    :cond_1
    const-string v0, "Home"

    return-object v0
.end method

.method private getContactDetails(Ljava/util/ArrayList;)Ljava/util/Set;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/content/Entity;",
            ">;)",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation

    .line 151
    .local p1, "entities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/Entity;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_d

    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Entity;

    invoke-virtual {v4}, Landroid/content/Entity;->getEntityValues()Landroid/content/ContentValues;

    move-result-object v4

    const-string v5, "_id"

    invoke-virtual {v4, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    goto/16 :goto_8

    .line 155
    :cond_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 156
    .local v4, "list":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/scab/Contact;>;"
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/Entity;

    .line 157
    .local v7, "entity":Landroid/content/Entity;
    new-instance v8, Lcom/sec/internal/ims/scab/Contact;

    invoke-virtual {v7}, Landroid/content/Entity;->getEntityValues()Landroid/content/ContentValues;

    move-result-object v9

    invoke-virtual {v9, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/sec/internal/ims/scab/Contact;-><init>(Ljava/lang/String;)V

    .line 158
    .local v8, "contact":Lcom/sec/internal/ims/scab/Contact;
    invoke-virtual {v7}, Landroid/content/Entity;->getEntityValues()Landroid/content/ContentValues;

    move-result-object v9

    const-string v10, "contact_id"

    invoke-virtual {v9, v10}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/sec/internal/ims/scab/Contact;->mContactId:Ljava/lang/String;

    .line 159
    invoke-virtual {v7}, Landroid/content/Entity;->getEntityValues()Landroid/content/ContentValues;

    move-result-object v9

    invoke-virtual {v9, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    .line 160
    iget-object v9, v0, Lcom/sec/internal/ims/scab/CABContactsDbReader;->mContext:Landroid/content/Context;

    iget-object v10, v8, Lcom/sec/internal/ims/scab/Contact;->mContactId:Ljava/lang/String;

    invoke-direct {v0, v9, v10}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->getContactSource(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/sec/internal/ims/scab/Contact;->mSource:Ljava/lang/String;

    .line 162
    invoke-virtual {v7}, Landroid/content/Entity;->getSubValues()Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/content/Entity$NamedContentValues;

    .line 163
    .local v10, "ncv":Landroid/content/Entity$NamedContentValues;
    iget-object v11, v10, Landroid/content/Entity$NamedContentValues;->values:Landroid/content/ContentValues;

    .line 164
    .local v11, "cv":Landroid/content/ContentValues;
    const-string v12, "mimetype"

    invoke-virtual {v11, v12}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 166
    .local v12, "mimeType":Ljava/lang/String;
    if-eqz v12, :cond_a

    .line 167
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_0

    :cond_1
    goto :goto_2

    :sswitch_0
    const-string/jumbo v14, "vnd.android.cursor.item/organization"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    const/4 v14, 0x3

    goto :goto_3

    :sswitch_1
    const-string/jumbo v14, "vnd.android.cursor.item/phone_v2"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    const/4 v14, 0x1

    goto :goto_3

    :sswitch_2
    const-string/jumbo v14, "vnd.android.cursor.item/postal-address_v2"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    const/4 v14, 0x4

    goto :goto_3

    :sswitch_3
    const-string/jumbo v14, "vnd.android.cursor.item/name"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    const/4 v14, 0x0

    goto :goto_3

    :sswitch_4
    const-string/jumbo v14, "vnd.android.cursor.item/email_v2"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    const/4 v14, 0x2

    goto :goto_3

    :goto_2
    const/4 v14, -0x1

    :goto_3
    const-string v15, "data6"

    const-string v3, "data5"

    const-string v13, "data4"

    const-string v2, "data3"

    const-string v1, "data1"

    move-object/from16 v16, v5

    const-string v5, "data2"

    if-eqz v14, :cond_9

    move-object/from16 v17, v6

    const/4 v6, 0x1

    if-eq v14, v6, :cond_7

    const/4 v6, 0x2

    if-eq v14, v6, :cond_5

    const/4 v6, 0x3

    if-eq v14, v6, :cond_4

    const/4 v6, 0x4

    if-eq v14, v6, :cond_2

    goto/16 :goto_7

    .line 201
    :cond_2
    new-instance v6, Lcom/sec/internal/ims/scab/Contact$Address;

    invoke-direct {v6}, Lcom/sec/internal/ims/scab/Contact$Address;-><init>()V

    .line 202
    .local v6, "address":Lcom/sec/internal/ims/scab/Contact$Address;
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    if-nez v14, :cond_3

    const/4 v5, 0x0

    goto :goto_4

    .line 203
    :cond_3
    nop

    .line 204
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 203
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->getAddressType(I)Ljava/lang/String;

    move-result-object v5

    :goto_4
    iput-object v5, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    .line 205
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    .line 207
    const-string v1, "data10"

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    .line 208
    const-string v1, "data7"

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    .line 209
    invoke-virtual {v11, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    .line 210
    invoke-virtual {v11, v15}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mNeiborhood:Ljava/lang/String;

    .line 211
    invoke-virtual {v11, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mPobox:Ljava/lang/String;

    .line 212
    const-string v1, "data9"

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    .line 213
    const-string v1, "data8"

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    .line 214
    invoke-virtual {v11, v13}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    .line 215
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/scab/Contact;->addAdddresstoList(Lcom/sec/internal/ims/scab/Contact$Address;)V

    goto/16 :goto_7

    .line 193
    .end local v6    # "address":Lcom/sec/internal/ims/scab/Contact$Address;
    :cond_4
    new-instance v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;

    invoke-direct {v2}, Lcom/sec/internal/ims/scab/Contact$ContactOrg;-><init>()V

    .line 194
    .local v2, "od":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    .line 195
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    .line 196
    invoke-virtual {v11, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    .line 197
    invoke-virtual {v11, v13}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    .line 198
    invoke-virtual {v8, v2}, Lcom/sec/internal/ims/scab/Contact;->addOrgDetailstoList(Lcom/sec/internal/ims/scab/Contact$ContactOrg;)V

    .line 199
    goto/16 :goto_7

    .line 185
    .end local v2    # "od":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    :cond_5
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_6

    const/4 v3, 0x0

    goto :goto_5

    .line 186
    :cond_6
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->getEmailType(I)Ljava/lang/String;

    move-result-object v3

    :goto_5
    nop

    .line 187
    .local v3, "emailType":Ljava/lang/String;
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 188
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v11, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 189
    .local v2, "label":Ljava/lang/String;
    new-instance v5, Lcom/sec/internal/ims/scab/Contact$ContactEmail;

    invoke-direct {v5, v1, v3, v2}, Lcom/sec/internal/ims/scab/Contact$ContactEmail;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/scab/Contact;->addEmailtoList(Lcom/sec/internal/ims/scab/Contact$ContactEmail;)V

    .line 190
    goto :goto_7

    .line 177
    .end local v1    # "value":Ljava/lang/String;
    .end local v2    # "label":Ljava/lang/String;
    .end local v3    # "emailType":Ljava/lang/String;
    :cond_7
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_8

    const/4 v3, 0x0

    goto :goto_6

    .line 178
    :cond_8
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->getPhoneType(I)Ljava/lang/String;

    move-result-object v3

    :goto_6
    nop

    .line 179
    .local v3, "phoneType":Ljava/lang/String;
    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 180
    .restart local v1    # "value":Ljava/lang/String;
    invoke-virtual {v11, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 181
    .restart local v2    # "label":Ljava/lang/String;
    new-instance v5, Lcom/sec/internal/ims/scab/Contact$ContactNumber;

    invoke-direct {v5, v1, v3, v2}, Lcom/sec/internal/ims/scab/Contact$ContactNumber;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Lcom/sec/internal/ims/scab/Contact;->addContactNumbertoList(Lcom/sec/internal/ims/scab/Contact$ContactNumber;)V

    .line 182
    goto :goto_7

    .line 169
    .end local v1    # "value":Ljava/lang/String;
    .end local v2    # "label":Ljava/lang/String;
    .end local v3    # "phoneType":Ljava/lang/String;
    :cond_9
    move-object/from16 v17, v6

    invoke-virtual {v11, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    .line 170
    invoke-virtual {v11, v13}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    .line 171
    invoke-virtual {v11, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    .line 172
    invoke-virtual {v11, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    .line 173
    invoke-virtual {v11, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    .line 174
    invoke-virtual {v11, v15}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    .line 175
    goto :goto_7

    .line 166
    :cond_a
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    .line 219
    .end local v10    # "ncv":Landroid/content/Entity$NamedContentValues;
    .end local v11    # "cv":Landroid/content/ContentValues;
    .end local v12    # "mimeType":Ljava/lang/String;
    :goto_7
    move-object/from16 v1, p1

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    const/4 v3, 0x0

    goto/16 :goto_1

    .line 220
    :cond_b
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    invoke-interface {v4, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 221
    .end local v7    # "entity":Landroid/content/Entity;
    .end local v8    # "contact":Lcom/sec/internal/ims/scab/Contact;
    move-object/from16 v1, p1

    const/4 v3, 0x0

    goto/16 :goto_0

    .line 222
    :cond_c
    return-object v4

    .line 153
    .end local v4    # "list":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/scab/Contact;>;"
    :cond_d
    :goto_8
    const/4 v1, 0x0

    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5d8d3afc -> :sswitch_4
        -0x4053a7f0 -> :sswitch_3
        -0x23d6087c -> :sswitch_2
        0x28c7a9f2 -> :sswitch_1
        0x291e75b8 -> :sswitch_0
    .end sparse-switch
.end method

.method private getContactSource(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "contactId"    # Ljava/lang/String;

    .line 90
    const/4 v0, 0x0

    .line 91
    .local v0, "source":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    .line 93
    .local v7, "cr":Landroid/content/ContentResolver;
    sget-object v2, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    const-string v8, "contact_status_label"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v3

    const/4 v1, 0x1

    new-array v5, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v5, v1

    const-string v4, "_id =?"

    const/4 v6, 0x0

    move-object v1, v7

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 97
    .local v1, "currentContacts":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 98
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 99
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    goto :goto_0

    .line 93
    :catchall_0
    move-exception v2

    .end local v0    # "source":Ljava/lang/String;
    .end local v1    # "currentContacts":Landroid/database/Cursor;
    .end local v7    # "cr":Landroid/content/ContentResolver;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABContactsDbReader;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "contactId":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 103
    .restart local v0    # "source":Ljava/lang/String;
    .restart local v1    # "currentContacts":Landroid/database/Cursor;
    .restart local v7    # "cr":Landroid/content/ContentResolver;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABContactsDbReader;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "contactId":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 105
    .end local v1    # "currentContacts":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method private getEmailType(I)Ljava/lang/String;
    .locals 1
    .param p1, "type"    # I

    .line 127
    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    .line 135
    const-string v0, "Other"

    return-object v0

    .line 133
    :cond_0
    const-string v0, "Mobile"

    return-object v0

    .line 131
    :cond_1
    const-string v0, "Work"

    return-object v0

    .line 129
    :cond_2
    const-string v0, "Home"

    return-object v0
.end method

.method private getPhoneType(I)Ljava/lang/String;
    .locals 1
    .param p1, "type"    # I

    .line 109
    packed-switch p1, :pswitch_data_0

    .line 122
    const-string v0, "Other"

    return-object v0

    .line 120
    :pswitch_0
    const-string v0, "Pager"

    return-object v0

    .line 118
    :pswitch_1
    const-string v0, "Fax"

    return-object v0

    .line 113
    :pswitch_2
    const-string v0, "Work"

    return-object v0

    .line 115
    :pswitch_3
    const-string v0, "Mobile"

    return-object v0

    .line 111
    :pswitch_4
    const-string v0, "Home"

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private readContactsFromRawContactsEntity(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Set;
    .locals 2
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation

    .line 66
    const/4 v0, 0x0

    const-string v1, "contact_id DESC"

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->readContactsFromRawContactsEntity([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private readContactsFromRawContactsEntity([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortorder"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABContactsDbReader;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 73
    .local v0, "cr":Landroid/content/ContentResolver;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v1

    .line 75
    .local v7, "rawContactEntities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/Entity;>;"
    sget-object v2, Landroid/provider/ContactsContract$RawContactsEntity;->CONTENT_URI:Landroid/net/Uri;

    move-object v1, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 77
    .local v1, "currentContacts":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 78
    :try_start_0
    invoke-static {v1}, Landroid/provider/ContactsContract$RawContacts;->newEntityIterator(Landroid/database/Cursor;)Landroid/content/EntityIterator;

    move-result-object v2

    .line 79
    .local v2, "ei":Landroid/content/EntityIterator;
    :goto_0
    invoke-interface {v2}, Landroid/content/EntityIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 80
    invoke-interface {v2}, Landroid/content/EntityIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Entity;

    .line 81
    .local v3, "entity":Landroid/content/Entity;
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    nop

    .end local v3    # "entity":Landroid/content/Entity;
    goto :goto_0

    .line 75
    .end local v2    # "ei":Landroid/content/EntityIterator;
    :catchall_0
    move-exception v2

    .end local v0    # "cr":Landroid/content/ContentResolver;
    .end local v1    # "currentContacts":Landroid/database/Cursor;
    .end local v7    # "rawContactEntities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/Entity;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABContactsDbReader;
    .end local p1    # "projection":[Ljava/lang/String;
    .end local p2    # "selection":Ljava/lang/String;
    .end local p3    # "selectionArgs":[Ljava/lang/String;
    .end local p4    # "sortorder":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 85
    .restart local v0    # "cr":Landroid/content/ContentResolver;
    .restart local v1    # "currentContacts":Landroid/database/Cursor;
    .restart local v7    # "rawContactEntities":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/Entity;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABContactsDbReader;
    .restart local p1    # "projection":[Ljava/lang/String;
    .restart local p2    # "selection":Ljava/lang/String;
    .restart local p3    # "selectionArgs":[Ljava/lang/String;
    .restart local p4    # "sortorder":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 86
    .end local v1    # "currentContacts":Landroid/database/Cursor;
    :cond_1
    invoke-direct {p0, v7}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->getContactDetails(Ljava/util/ArrayList;)Ljava/util/Set;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public readContacts(Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;)Ljava/util/List;
    .locals 8
    .param p1, "range"    # Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;"
        }
    .end annotation

    .line 42
    sget-object v0, Lcom/sec/internal/ims/scab/CABContactsDbReader;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "readContacts: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    if-nez p1, :cond_0

    .line 44
    const/4 v0, 0x0

    return-object v0

    .line 46
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 47
    .local v0, "contacts":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/scab/Contact;>;"
    sget-object v1, Lcom/sec/internal/ims/scab/CABContactsDbReader;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "reading contacts from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    iget-wide v1, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    iget-wide v3, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gez v1, :cond_1

    .line 49
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    iget-wide v4, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 51
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    iget-wide v3, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 49
    const-string v2, "_id >=? AND _id <=?"

    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->readContactsFromRawContactsEntity(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 52
    :cond_1
    iget-wide v4, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    iget-wide v6, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    cmp-long v1, v4, v6

    if-nez v1, :cond_3

    .line 53
    new-array v1, v2, [Ljava/lang/String;

    iget-wide v4, p1, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 54
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    .line 53
    const-string v2, "_id =?"

    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/scab/CABContactsDbReader;->readContactsFromRawContactsEntity(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 55
    .local v1, "list":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/scab/Contact;>;"
    sget-object v2, Lcom/sec/internal/ims/scab/CABContactsDbReader;->LOG_TAG:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v3, "null"

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    if-eqz v1, :cond_3

    .line 57
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 61
    .end local v1    # "list":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/scab/Contact;>;"
    :cond_3
    :goto_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method
