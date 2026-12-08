.class public Lcom/sec/internal/ims/options/CapabilityStorage;
.super Ljava/lang/Object;
.source "CapabilityStorage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/CapabilityStorage$ContactCapability;,
        Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;,
        Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;,
        Lcom/sec/internal/ims/options/CapabilityStorage$CapabilitiesTable;,
        Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;
    }
.end annotation


# static fields
.field public static final ACCOUNT_TYPE:Ljava/lang/String; = "com.samsung.ims.rcs"

.field public static final ACCOUNT_USERNAME:Ljava/lang/String; = "RCS"

.field private static final APPLY_BATCH_MAX_SIZE:I = 0x64

.field private static final APPLY_BATCH_TIMEOUT:I = 0x3e8

.field private static final LOG_TAG:Ljava/lang/String; = "CapabilityStorage"

.field private static final MIMETYPE_RCSE:Ljava/lang/String; = "vnd.android.cursor.item/rcs_data"

.field private static mUpdater:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;


# instance fields
.field private mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

.field private final mContext:Landroid/content/Context;

.field private final mDataUri:Landroid/net/Uri;

.field private final mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mIsKor:Z

.field private mNeedResetRcsData:Z

.field private mPhoneId:I

.field private final mRawContactUri:Landroid/net/Uri;

.field private mUserId:I


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 675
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

    .line 79
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage;->mUpdater:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/options/CapabilitiesCache;I)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "capabilitiesCache"    # Lcom/sec/internal/ims/options/CapabilitiesCache;
    .param p3, "phoneId"    # I

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mUserId:I

    .line 74
    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mPhoneId:I

    .line 75
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mIsKor:Z

    .line 76
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mNeedResetRcsData:Z

    .line 90
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "CapabilityStorage"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 151
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    .line 152
    iput-object p2, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    .line 154
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    .line 155
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;-><init>(Lcom/sec/internal/ims/options/CapabilityStorage;Lcom/sec/internal/ims/options/CapabilityStorage$1;)V

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityStorage;->mUpdater:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    .line 157
    sget-object v0, Landroid/provider/ContactsContract$RawContacts;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 158
    const-string v1, "account_name"

    const-string v2, "RCS"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 159
    const-string v1, "account_type"

    const-string v2, "com.samsung.ims.rcs"

    invoke-virtual {v0, v1, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 160
    const-string/jumbo v1, "true"

    const-string v2, "caller_is_syncadapter"

    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mRawContactUri:Landroid/net/Uri;

    .line 162
    sget-object v0, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 163
    invoke-virtual {v0, v2, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 164
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDataUri:Landroid/net/Uri;

    .line 165
    iput p3, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mPhoneId:I

    .line 166
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/options/CapabilityStorage;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityStorage;

    .line 65
    iget v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mUserId:I

    return v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/options/CapabilityStorage;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityStorage;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/options/CapabilityStorage;)Lcom/sec/internal/ims/util/SimpleEventLog;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityStorage;

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    return-object v0
.end method

.method static synthetic access$400()Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;
    .locals 1

    .line 65
    sget-object v0, Lcom/sec/internal/ims/options/CapabilityStorage;->mUpdater:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    return-object v0
.end method

.method private addOpsToCreateRcsRawContact(Ljava/util/ArrayList;Lcom/sec/ims/options/Capabilities;)V
    .locals 8
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;",
            "Lcom/sec/ims/options/Capabilities;",
            ")V"
        }
    .end annotation

    .line 789
    .local p1, "ops":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Create RCS rawcontact for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityStorage"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 792
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 793
    .local v0, "rawContactRefIms":I
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mRawContactUri:Landroid/net/Uri;

    .line 794
    invoke-static {v1}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 796
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 795
    const-string v3, "aggregation_mode"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 797
    const-string v2, "account_type"

    const-string v3, "com.samsung.ims.rcs"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 798
    const-string v2, "account_name"

    const-string v3, "RCS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 799
    const-string/jumbo v2, "raw_contact_is_read_only"

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v1

    .line 793
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 801
    const-wide/16 v5, -0x1

    move-object v2, p0

    move-object v3, p1

    move v4, v0

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/options/CapabilityStorage;->addOpsToUpdateMimeTypes(Ljava/util/List;IJLcom/sec/ims/options/Capabilities;)V

    .line 802
    return-void
.end method

.method private addOpsToUpdateMimeTypes(Ljava/util/List;IJLcom/sec/ims/options/Capabilities;)V
    .locals 19
    .param p2, "rawContactRefIms"    # I
    .param p3, "rawContactId"    # J
    .param p5, "capex"    # Lcom/sec/ims/options/Capabilities;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ContentProviderOperation;",
            ">;IJ",
            "Lcom/sec/ims/options/Capabilities;",
            ")V"
        }
    .end annotation

    .line 710
    .local p1, "ops":Ljava/util/List;, "Ljava/util/List<Landroid/content/ContentProviderOperation;>;"
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    move-object/from16 v9, p5

    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v10

    .line 711
    .local v10, "number":Ljava/lang/String;
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    .line 714
    .local v11, "displayName":Ljava/lang/String;
    iget-object v0, v6, Lcom/sec/internal/ims/options/CapabilityStorage;->mDataUri:Landroid/net/Uri;

    invoke-static {v0}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 715
    .local v0, "builder":Landroid/content/ContentProviderOperation$Builder;
    const-string/jumbo v12, "raw_contact_id"

    if-ltz v8, :cond_0

    .line 716
    invoke-virtual {v0, v12, v8}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    goto :goto_0

    .line 718
    :cond_0
    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v12, v1}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    .line 720
    :goto_0
    const-string v13, "mimetype"

    const-string/jumbo v1, "vnd.android.cursor.item/com.gsma.services.rcs.number"

    invoke-virtual {v0, v13, v1}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 721
    const-string v14, "data1"

    invoke-virtual {v1, v14, v10}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 722
    const-string v15, "1"

    const-string v5, "is_read_only"

    invoke-virtual {v1, v5, v15}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v1

    .line 720
    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 725
    iget-object v1, v6, Lcom/sec/internal/ims/options/CapabilityStorage;->mDataUri:Landroid/net/Uri;

    invoke-static {v1}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 726
    .end local v0    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .local v4, "builder":Landroid/content/ContentProviderOperation$Builder;
    if-ltz v8, :cond_1

    .line 727
    invoke-virtual {v4, v12, v8}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    goto :goto_1

    .line 729
    :cond_1
    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v12, v0}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    .line 731
    :goto_1
    nop

    .line 732
    const-string/jumbo v0, "vnd.android.cursor.item/name"

    invoke-virtual {v4, v13, v0}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 733
    invoke-virtual {v0, v14, v11}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    .line 734
    invoke-virtual {v0, v5, v15}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v0

    .line 731
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 737
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    invoke-virtual {v9, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 738
    sget-object v16, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_FILE_TRANSFER:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-object/from16 v17, v4

    .end local v4    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .local v17, "builder":Landroid/content/ContentProviderOperation$Builder;
    move-object v4, v10

    move-object/from16 v18, v11

    move-object v11, v5

    .end local v11    # "displayName":Ljava/lang/String;
    .local v18, "displayName":Ljava/lang/String;
    move-object/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->createMimeTypeForContact(IJLjava/lang/String;Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;)Landroid/content/ContentProviderOperation;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 737
    .end local v17    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .end local v18    # "displayName":Ljava/lang/String;
    .restart local v4    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .restart local v11    # "displayName":Ljava/lang/String;
    :cond_2
    move-object/from16 v17, v4

    move-object/from16 v18, v11

    move-object v11, v5

    .line 742
    .end local v4    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .end local v11    # "displayName":Ljava/lang/String;
    .restart local v17    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .restart local v18    # "displayName":Ljava/lang/String;
    :goto_2
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    invoke-virtual {v9, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 743
    sget-object v5, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_IMAGE_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->createMimeTypeForContact(IJLjava/lang/String;Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;)Landroid/content/ContentProviderOperation;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 746
    :cond_3
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    invoke-virtual {v9, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 747
    sget-object v5, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_IM_SESSION:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->createMimeTypeForContact(IJLjava/lang/String;Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;)Landroid/content/ContentProviderOperation;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 750
    :cond_4
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    invoke-virtual {v9, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 751
    sget-object v5, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_VIDEO_SHARE:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->createMimeTypeForContact(IJLjava/lang/String;Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;)Landroid/content/ContentProviderOperation;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 754
    :cond_5
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    invoke-virtual {v9, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 755
    sget-object v5, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_GEOLOCATION_PUSH:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-object v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->createMimeTypeForContact(IJLjava/lang/String;Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;)Landroid/content/ContentProviderOperation;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 759
    :cond_6
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v0

    .line 760
    .local v0, "exts":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "data2"

    if-lez v1, :cond_8

    .line 761
    iget-object v1, v6, Lcom/sec/internal/ims/options/CapabilityStorage;->mDataUri:Landroid/net/Uri;

    invoke-static {v1}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v4

    .line 762
    .end local v17    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .restart local v4    # "builder":Landroid/content/ContentProviderOperation$Builder;
    if-ltz v8, :cond_7

    .line 763
    invoke-virtual {v4, v12, v8}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    goto :goto_3

    .line 765
    :cond_7
    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v4, v12, v1}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    .line 767
    :goto_3
    const-string/jumbo v1, "vnd.android.cursor.item/com.gsma.services.rcs.extensions"

    invoke-virtual {v4, v13, v1}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 768
    invoke-virtual {v1, v14, v10}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 769
    const-string v3, ";"

    invoke-static {v3, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    iget-object v3, v6, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->CAPABILITY_EXTENSIONS:Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 771
    invoke-virtual {v5}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->getDetails()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 770
    const-string v5, "data3"

    invoke-virtual {v1, v5, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 772
    invoke-virtual {v1, v11, v15}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 773
    invoke-virtual {v1}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v1

    .line 767
    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v17, v4

    .line 776
    .end local v4    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .restart local v17    # "builder":Landroid/content/ContentProviderOperation$Builder;
    :cond_8
    iget-object v1, v6, Lcom/sec/internal/ims/options/CapabilityStorage;->mDataUri:Landroid/net/Uri;

    invoke-static {v1}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v1

    .line 777
    .end local v17    # "builder":Landroid/content/ContentProviderOperation$Builder;
    .local v1, "builder":Landroid/content/ContentProviderOperation$Builder;
    if-ltz v8, :cond_9

    .line 778
    invoke-virtual {v1, v12, v8}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    goto :goto_4

    .line 780
    :cond_9
    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v12, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    .line 782
    :goto_4
    const-string/jumbo v3, "vnd.android.cursor.item/com.gsma.services.rcs.registration-state"

    invoke-virtual {v1, v13, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 783
    invoke-virtual {v3, v14, v10}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 784
    invoke-virtual/range {p5 .. p5}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v2

    .line 785
    invoke-virtual {v2, v11, v15}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v2

    .line 782
    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 786
    return-void
.end method

.method private checkAndDeleteGarbageRcsData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 21
    .param p1, "rawContactId"    # Ljava/lang/String;
    .param p2, "phoneNumber"    # Ljava/lang/String;

    .line 1069
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v15

    .line 1071
    .local v15, "remoteUri":Landroid/net/Uri;
    const-string v0, "data1"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    .line 1072
    .local v5, "prj":[Ljava/lang/String;
    const-string/jumbo v16, "raw_contact_id = ? AND data1 <> ? AND mimetype = ?"

    .line 1075
    .local v16, "sel":Ljava/lang/String;
    const/4 v0, 0x3

    new-array v7, v0, [Ljava/lang/String;

    const/4 v14, 0x0

    aput-object v2, v7, v14

    const/16 v17, 0x1

    aput-object p2, v7, v17

    const-string/jumbo v18, "vnd.android.cursor.item/rcs_data"

    const/16 v19, 0x2

    aput-object v18, v7, v19

    .line 1077
    .local v7, "selArgs":[Ljava/lang/String;
    iget-object v3, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v15

    move-object/from16 v6, v16

    invoke-virtual/range {v3 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 1080
    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 1115
    if-eqz v3, :cond_0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1081
    :cond_0
    return-void

    .line 1083
    :cond_1
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v6, :cond_2

    .line 1115
    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1084
    return-void

    .line 1088
    :cond_2
    :goto_0
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1089
    invoke-interface {v3, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1091
    .local v6, "garbageNumber":Ljava/lang/String;
    const-string/jumbo v8, "raw_contact_id"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v10

    .line 1092
    .local v10, "prj2":[Ljava/lang/String;
    const-string/jumbo v11, "raw_contact_id = ? AND data1 = ? AND mimetype <> ?"

    .line 1095
    .local v11, "sel2":Ljava/lang/String;
    new-array v12, v0, [Ljava/lang/String;

    aput-object v2, v12, v14

    aput-object v6, v12, v17

    aput-object v18, v12, v19

    .line 1097
    .local v12, "selArgs2":[Ljava/lang/String;
    iget-object v8, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const/4 v13, 0x0

    const/16 v20, 0x0

    move-object v9, v15

    move v0, v14

    move-object/from16 v14, v20

    invoke-virtual/range {v8 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1100
    .local v8, "cursor2":Landroid/database/Cursor;
    const-string v9, "CapabilityStorage"

    if-eqz v8, :cond_3

    .line 1101
    :try_start_2
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v13

    if-lez v13, :cond_3

    .line 1102
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1103
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 1104
    .local v13, "rawId":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "checkAndDeleteGarbageRcsData: "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " has rawContactId("

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), so this is not garbage data"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1109
    :try_start_3
    invoke-static {v4, v8}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/4 v0, 0x3

    const/4 v14, 0x0

    goto :goto_0

    .line 1097
    .end local v13    # "rawId":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v4, v0

    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "prj":[Ljava/lang/String;
    .end local v6    # "garbageNumber":Ljava/lang/String;
    .end local v7    # "selArgs":[Ljava/lang/String;
    .end local v8    # "cursor2":Landroid/database/Cursor;
    .end local v10    # "prj2":[Ljava/lang/String;
    .end local v11    # "sel2":Ljava/lang/String;
    .end local v12    # "selArgs2":[Ljava/lang/String;
    .end local v15    # "remoteUri":Landroid/net/Uri;
    .end local v16    # "sel":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .end local p1    # "rawContactId":Ljava/lang/String;
    .end local p2    # "phoneNumber":Ljava/lang/String;
    :try_start_4
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1109
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "prj":[Ljava/lang/String;
    .restart local v6    # "garbageNumber":Ljava/lang/String;
    .restart local v7    # "selArgs":[Ljava/lang/String;
    .restart local v8    # "cursor2":Landroid/database/Cursor;
    .restart local v10    # "prj2":[Ljava/lang/String;
    .restart local v11    # "sel2":Ljava/lang/String;
    .restart local v12    # "selArgs2":[Ljava/lang/String;
    .restart local v15    # "remoteUri":Landroid/net/Uri;
    .restart local v16    # "sel":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .restart local p1    # "rawContactId":Ljava/lang/String;
    .restart local p2    # "phoneNumber":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_5
    invoke-static {v4, v8}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "prj":[Ljava/lang/String;
    .end local v7    # "selArgs":[Ljava/lang/String;
    .end local v15    # "remoteUri":Landroid/net/Uri;
    .end local v16    # "sel":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .end local p1    # "rawContactId":Ljava/lang/String;
    .end local p2    # "phoneNumber":Ljava/lang/String;
    throw v9

    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "prj":[Ljava/lang/String;
    .restart local v7    # "selArgs":[Ljava/lang/String;
    .restart local v15    # "remoteUri":Landroid/net/Uri;
    .restart local v16    # "sel":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .restart local p1    # "rawContactId":Ljava/lang/String;
    .restart local p2    # "phoneNumber":Ljava/lang/String;
    :cond_3
    if-eqz v8, :cond_4

    invoke-static {v4, v8}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1111
    .end local v8    # "cursor2":Landroid/database/Cursor;
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "checkAndDeleteGarbageRcsData: remove garbageNumber("

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "), rawContactId("

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ") from Contact DB"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    invoke-direct {v1, v2, v6}, Lcom/sec/internal/ims/options/CapabilityStorage;->deleteFromContactDB(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1114
    .end local v6    # "garbageNumber":Ljava/lang/String;
    .end local v10    # "prj2":[Ljava/lang/String;
    .end local v11    # "sel2":Ljava/lang/String;
    .end local v12    # "selArgs2":[Ljava/lang/String;
    const/4 v0, 0x3

    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1115
    :cond_5
    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1116
    .end local v3    # "cursor":Landroid/database/Cursor;
    return-void

    .line 1077
    .restart local v3    # "cursor":Landroid/database/Cursor;
    :catchall_2
    move-exception v0

    move-object v4, v0

    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v5    # "prj":[Ljava/lang/String;
    .end local v7    # "selArgs":[Ljava/lang/String;
    .end local v15    # "remoteUri":Landroid/net/Uri;
    .end local v16    # "sel":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .end local p1    # "rawContactId":Ljava/lang/String;
    .end local p2    # "phoneNumber":Ljava/lang/String;
    :try_start_6
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1115
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "prj":[Ljava/lang/String;
    .restart local v7    # "selArgs":[Ljava/lang/String;
    .restart local v15    # "remoteUri":Landroid/net/Uri;
    .restart local v16    # "sel":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .restart local p1    # "rawContactId":Ljava/lang/String;
    .restart local p2    # "phoneNumber":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v6, v0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6
.end method

.method private checkCapability(Lcom/sec/ims/options/Capabilities;)I
    .locals 4
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;

    .line 1192
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_MMTEL_VIDEO:I

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1193
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1194
    const/4 v0, 0x6

    return v0

    .line 1196
    :cond_0
    const/4 v0, 0x7

    return v0

    .line 1198
    :cond_1
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_5

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 1201
    :cond_2
    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_4

    sget v0, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    .line 1202
    invoke-virtual {p1, v0}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mIsKor:Z

    if-eqz v0, :cond_3

    .line 1203
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v0

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_3

    goto :goto_0

    .line 1207
    :cond_3
    const/4 v0, 0x0

    return v0

    .line 1205
    :cond_4
    :goto_0
    const/4 v0, -0x1

    return v0

    .line 1200
    :cond_5
    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method private createMimeTypeForContact(IJLjava/lang/String;Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;)Landroid/content/ContentProviderOperation;
    .locals 6
    .param p1, "rawContactIdRef"    # I
    .param p2, "rawContactId"    # J
    .param p4, "number"    # Ljava/lang/String;
    .param p5, "mimeType"    # Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;

    .line 688
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p5}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->getSummary()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 689
    .local v0, "mimeTypeDescriptionSummary":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p5}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->getDetails()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 691
    .local v1, "mimeTypeDescriptionDetails":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDataUri:Landroid/net/Uri;

    .line 692
    invoke-static {v2}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v2

    .line 694
    .local v2, "builder":Landroid/content/ContentProviderOperation$Builder;
    const-string/jumbo v3, "raw_contact_id"

    if-ltz p1, :cond_0

    .line 695
    invoke-virtual {v2, v3, p1}, Landroid/content/ContentProviderOperation$Builder;->withValueBackReference(Ljava/lang/String;I)Landroid/content/ContentProviderOperation$Builder;

    goto :goto_0

    .line 697
    :cond_0
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    .line 700
    :goto_0
    invoke-virtual {p5}, Lcom/sec/internal/ims/options/CapabilityStorage$MimeType;->getMimeType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mimetype"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 701
    const-string v4, "data1"

    invoke-virtual {v3, v4, p4}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 702
    const-string v4, "data2"

    invoke-virtual {v3, v4, v0}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 703
    const-string v4, "data3"

    invoke-virtual {v3, v4, v1}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 704
    const-string v4, "is_read_only"

    const-string v5, "1"

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentProviderOperation$Builder;->withValue(Ljava/lang/String;Ljava/lang/Object;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v3

    .line 700
    return-object v3
.end method

.method private deleteAllRcsDataFromContactDB()V
    .locals 6

    .line 990
    const-string v0, "CapabilityStorage"

    const-string v1, "deleteAllRcsDataFromContactDB:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 991
    sget-object v1, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v1

    .line 993
    .local v1, "remoteUri":Landroid/net/Uri;
    const-string v2, "mimetype = ?"

    .line 994
    .local v2, "sel":Ljava/lang/String;
    const-string/jumbo v3, "vnd.android.cursor.item/rcs_data"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 997
    .local v3, "selArgs":[Ljava/lang/String;
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1001
    :catch_0
    move-exception v4

    .line 1002
    .local v4, "e":Landroid/database/sqlite/SQLiteException;
    const-string v5, "SQLiteException!"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteException;->printStackTrace()V

    goto :goto_1

    .line 998
    .end local v4    # "e":Landroid/database/sqlite/SQLiteException;
    :catch_1
    move-exception v4

    .line 999
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    const-string v5, "deleteAllRcsDataFromContactDB: IllegalArgumentException"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    invoke-virtual {v4}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 1004
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    nop

    .line 1005
    :goto_1
    return-void
.end method

.method private deleteFromContactDB(Ljava/lang/String;)V
    .locals 6
    .param p1, "phoneNumber"    # Ljava/lang/String;

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteFromContactDB: phoneNumber : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityStorage"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 952
    sget-object v0, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    .line 954
    .local v0, "remoteUri":Landroid/net/Uri;
    const-string v2, "Data.DATA1 = ? AND mimetype_id = (SELECT _id FROM mimetypes WHERE mimetype = ?)"

    .line 956
    .local v2, "sel":Ljava/lang/String;
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    const-string/jumbo v5, "vnd.android.cursor.item/rcs_data"

    aput-object v5, v3, v4

    .line 959
    .local v3, "selArgs":[Ljava/lang/String;
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v0, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 963
    :catch_0
    move-exception v4

    .line 964
    .local v4, "e":Landroid/database/sqlite/SQLiteException;
    const-string v5, "SQLiteException!"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 965
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteException;->printStackTrace()V

    goto :goto_1

    .line 960
    .end local v4    # "e":Landroid/database/sqlite/SQLiteException;
    :catch_1
    move-exception v4

    .line 961
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    const-string v5, "deleteFromContactDB: IllegalArgumentException"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 962
    invoke-virtual {v4}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 966
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    nop

    .line 967
    :goto_1
    return-void
.end method

.method private deleteFromContactDB(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "rawContactId"    # Ljava/lang/String;
    .param p2, "phoneNumber"    # Ljava/lang/String;

    .line 970
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deleteFromContactDB: phoneNumber = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", rawContactId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityStorage"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 971
    sget-object v0, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    .line 973
    .local v0, "remoteUri":Landroid/net/Uri;
    const-string/jumbo v2, "raw_contact_id = ? AND data1 = ? AND mimetype_id = (SELECT _id FROM mimetypes WHERE mimetype = ?)"

    .line 976
    .local v2, "sel":Ljava/lang/String;
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object p2, v3, v4

    const/4 v4, 0x2

    const-string/jumbo v5, "vnd.android.cursor.item/rcs_data"

    aput-object v5, v3, v4

    .line 979
    .local v3, "selArgs":[Ljava/lang/String;
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v0, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 983
    :catch_0
    move-exception v4

    .line 984
    .local v4, "e":Landroid/database/sqlite/SQLiteException;
    const-string v5, "SQLiteException!"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 985
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteException;->printStackTrace()V

    goto :goto_1

    .line 980
    .end local v4    # "e":Landroid/database/sqlite/SQLiteException;
    :catch_1
    move-exception v4

    .line 981
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    const-string v5, "deleteFromContactDB: IllegalArgumentException"

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 982
    invoke-virtual {v4}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 986
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    nop

    .line 987
    :goto_1
    return-void
.end method

.method private endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 311
    const-string v0, "CapabilityStorage"

    if-nez p1, :cond_0

    .line 312
    const-string v1, "endTransaction: db is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    return-void

    .line 317
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 324
    :goto_0
    goto :goto_1

    .line 322
    :catch_0
    move-exception v1

    .line 323
    .local v1, "e":Landroid/database/SQLException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "endTransaction: SQLException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 320
    .end local v1    # "e":Landroid/database/SQLException;
    :catch_1
    move-exception v1

    .line 321
    .local v1, "e":Landroid/database/sqlite/SQLiteFullException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "endTransaction: SQLiteFullException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteFullException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_0

    .line 318
    :catch_2
    move-exception v1

    .line 319
    .local v1, "e":Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "endTransaction: IllegalStateException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "e":Ljava/lang/IllegalStateException;
    goto :goto_0

    .line 325
    :goto_1
    return-void
.end method

.method private fillCapexInfo(Landroid/content/ContentValues;Lcom/sec/ims/options/Capabilities;)V
    .locals 4
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "capex"    # Lcom/sec/ims/options/Capabilities;

    .line 328
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "contact_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "uri"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "available"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 331
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string/jumbo v1, "timestamp"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 332
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "display_name"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v0

    const-string v1, "number"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "features"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 335
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getAvailableFeatures()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "avail_features"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 336
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "phone_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 338
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    .local v0, "ext":Ljava/lang/StringBuilder;
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 340
    .local v1, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 341
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 343
    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 346
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ext_features"

    invoke-virtual {p1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->hasPresenceSupport()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "presence_support"

    invoke-virtual {p1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 348
    invoke-virtual {p2}, Lcom/sec/ims/options/Capabilities;->getLegacyLatching()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "legacy_latching"

    invoke-virtual {p1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 349
    return-void
.end method

.method private getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 2
    .param p1, "contentUri"    # Landroid/net/Uri;

    .line 1120
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v0

    .line 1121
    .local v0, "userId":I
    invoke-static {p1, v0}, Lcom/sec/ims/extensions/Extensions$ContentProvider;->maybeAddUserId(Landroid/net/Uri;I)Landroid/net/Uri;

    move-result-object v1

    .line 1122
    .local v1, "remoteUri":Landroid/net/Uri;
    return-object v1
.end method

.method private insertToContactDB(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;)V
    .locals 10
    .param p1, "rawContactId"    # Ljava/lang/String;
    .param p2, "phoneNumber"    # Ljava/lang/String;
    .param p3, "normalizedNumber"    # Ljava/lang/String;
    .param p4, "capex"    # Lcom/sec/ims/options/Capabilities;

    .line 1033
    invoke-direct {p0, p4}, Lcom/sec/internal/ims/options/CapabilityStorage;->checkCapability(Lcom/sec/ims/options/Capabilities;)I

    move-result v0

    .line 1034
    .local v0, "cap":I
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 1035
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    const-string v2, "CapabilityStorage"

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isRjil()Z

    move-result v3

    if-nez v3, :cond_0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 1039
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/options/CapabilityStorage;->checkAndDeleteGarbageRcsData(Ljava/lang/String;Ljava/lang/String;)V

    .line 1041
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    .line 1042
    .local v3, "capa":Ljava/lang/String;
    invoke-virtual {p4}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    .line 1043
    .local v4, "time":Ljava/lang/String;
    invoke-virtual {p4}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    .line 1044
    .local v5, "longFeatures":Ljava/lang/String;
    invoke-virtual {p4}, Lcom/sec/ims/options/Capabilities;->getAvailableFeatures()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v6

    .line 1046
    .local v6, "longAvailableFeatures":Ljava/lang/String;
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 1047
    .local v7, "values":Landroid/content/ContentValues;
    const-string v8, "mimetype"

    const-string/jumbo v9, "vnd.android.cursor.item/rcs_data"

    invoke-virtual {v7, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1048
    const-string/jumbo v8, "raw_contact_id"

    invoke-virtual {v7, v8, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1049
    const-string v8, "data1"

    invoke-virtual {v7, v8, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    const-string v8, "data2"

    invoke-virtual {v7, v8, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    const-string v8, "data3"

    invoke-virtual {v7, v8, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1052
    const-string v8, "data4"

    invoke-virtual {v7, v8, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1053
    const-string v8, "data5"

    invoke-virtual {v7, v8, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1054
    const-string v8, "data6"

    invoke-virtual {v7, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1056
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "insertToContactDB: phoneNumber = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", rawContactId = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", longFeatures = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", longAvailableFeatures = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1060
    sget-object v2, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v2

    .line 1062
    .local v2, "remoteUri":Landroid/net/Uri;
    nop

    .line 1063
    invoke-static {v2}, Landroid/content/ContentProviderOperation;->newInsert(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v8

    .line 1064
    invoke-virtual {v8, v7}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v8

    .line 1065
    .local v8, "op":Landroid/content/ContentProviderOperation;
    sget-object v9, Lcom/sec/internal/ims/options/CapabilityStorage;->mUpdater:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->tryPut(Landroid/content/ContentProviderOperation;)V

    .line 1066
    return-void

    .line 1036
    .end local v2    # "remoteUri":Landroid/net/Uri;
    .end local v3    # "capa":Ljava/lang/String;
    .end local v4    # "time":Ljava/lang/String;
    .end local v5    # "longFeatures":Ljava/lang/String;
    .end local v6    # "longAvailableFeatures":Ljava/lang/String;
    .end local v7    # "values":Landroid/content/ContentValues;
    .end local v8    # "op":Landroid/content/ContentProviderOperation;
    :cond_1
    :goto_0
    const-string v3, "insertToContactDB: Ignore inserting CAPABLE_NULL or CAPABLE_NONE"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1037
    return-void
.end method

.method private persistToContactDbForORC(Lcom/sec/ims/options/Capabilities;)V
    .locals 12
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;

    .line 580
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v0

    .line 581
    .local v0, "am":Landroid/accounts/AccountManager;
    const/4 v1, 0x0

    .line 583
    .local v1, "account":Landroid/accounts/Account;
    const-string v2, "com.samsung.ims.rcs"

    invoke-virtual {v0, v2}, Landroid/accounts/AccountManager;->getAccountsByType(Ljava/lang/String;)[Landroid/accounts/Account;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const-string v7, "RCS"

    if-ge v6, v4, :cond_1

    aget-object v8, v3, v6

    .line 584
    .local v8, "ac":Landroid/accounts/Account;
    iget-object v9, v8, Landroid/accounts/Account;->name:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 585
    move-object v1, v8

    .line 586
    goto :goto_1

    .line 583
    .end local v8    # "ac":Landroid/accounts/Account;
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 590
    :cond_1
    :goto_1
    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 591
    new-instance v4, Landroid/accounts/Account;

    invoke-direct {v4, v7, v2}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v4

    .line 592
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v2

    .line 593
    .local v2, "accountManager":Landroid/accounts/AccountManager;
    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4, v4}, Landroid/accounts/AccountManager;->addAccountExplicitly(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;)Z

    move-result v4

    .line 594
    .local v4, "resource":Z
    if-nez v4, :cond_2

    .line 595
    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    const-string v7, "Failed to create RCS account!"

    invoke-static {v6, v7, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 599
    .end local v2    # "accountManager":Landroid/accounts/AccountManager;
    .end local v4    # "resource":Z
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "persistToContactDbForORC: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "CapabilityStorage"

    invoke-static {v4, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v2

    .line 603
    .local v2, "contactId":Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 604
    .local v6, "cr":Landroid/content/ContentResolver;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 607
    .local v7, "ops":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentProviderOperation;>;"
    iget-object v8, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mRawContactUri:Landroid/net/Uri;

    invoke-static {v8}, Landroid/content/ContentProviderOperation;->newDelete(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v8

    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v5

    .line 608
    const-string v5, "contact_id = ?"

    invoke-virtual {v8, v5, v3}, Landroid/content/ContentProviderOperation$Builder;->withSelection(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v3

    .line 610
    invoke-virtual {v3}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v3

    .line 607
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 612
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v8

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v10, v3

    cmp-long v3, v8, v10

    if-nez v3, :cond_3

    .line 613
    const-string/jumbo v3, "persistToContactDbForORC: non RCS user"

    invoke-static {v4, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 615
    :cond_3
    invoke-direct {p0, v7, p1}, Lcom/sec/internal/ims/options/CapabilityStorage;->addOpsToCreateRcsRawContact(Ljava/util/ArrayList;Lcom/sec/ims/options/Capabilities;)V

    .line 619
    :goto_2
    :try_start_0
    const-string v3, "com.android.contacts"

    invoke-virtual {v6, v3, v7}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/content/OperationApplicationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 623
    nop

    .line 624
    return-void

    .line 620
    :catch_0
    move-exception v3

    .line 621
    .local v3, "e":Ljava/lang/Exception;
    const-string v5, "Failed to update raw contact!"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 622
    return-void
.end method

.method private putCapabilityToContactDB(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;Z)V
    .locals 24
    .param p1, "phoneNumber"    # Ljava/lang/String;
    .param p2, "normalizedNumber"    # Ljava/lang/String;
    .param p3, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p4, "isNotifyUpdated"    # Z

    .line 806
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const/4 v0, 0x0

    .line 807
    .local v0, "remoteUri":Landroid/net/Uri;
    const/4 v5, 0x0

    .line 808
    .local v5, "prj":[Ljava/lang/String;
    const/4 v6, 0x0

    .line 809
    .local v6, "sel":Ljava/lang/String;
    const/4 v7, 0x0

    .line 810
    .local v7, "selArgs":[Ljava/lang/String;
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 811
    .local v8, "rcsFeatures":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 816
    .local v9, "rcsAvailableFeatures":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget v10, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mUserId:I

    const-string v11, "data2"

    const-string v12, "data6"

    const-string v13, "data5"

    const-string v14, "mimetype"

    if-nez v10, :cond_0

    .line 817
    sget-object v10, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v1, v10}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    .line 818
    const-string/jumbo v10, "raw_contact_id"

    filled-new-array {v10, v14, v13, v12, v11}, [Ljava/lang/String;

    move-result-object v10

    move-object v5, v10

    .line 825
    const-string v6, "data1 = ? AND (mimetype = ? OR mimetype = ?)"

    move-object/from16 v17, v6

    move-object v6, v5

    move-object v5, v0

    goto :goto_0

    .line 828
    :cond_0
    sget-object v10, Landroid/provider/ContactsContract$RawContactsEntity;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v1, v10}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    .line 829
    const-string v10, "_id"

    filled-new-array {v10, v14, v13, v12, v11}, [Ljava/lang/String;

    move-result-object v10

    move-object v5, v10

    .line 836
    const-string v6, "data1 = ? AND (mimetype = ? OR mimetype = ?)"

    move-object/from16 v17, v6

    move-object v6, v5

    move-object v5, v0

    .line 840
    .end local v0    # "remoteUri":Landroid/net/Uri;
    .local v5, "remoteUri":Landroid/net/Uri;
    .local v6, "prj":[Ljava/lang/String;
    .local v17, "sel":Ljava/lang/String;
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "putCapabilityToContactDB: remoteUri = "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v15, "CapabilityStorage"

    invoke-static {v15, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    const/4 v0, 0x3

    new-array v14, v0, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v2, v14, v13

    const/4 v12, 0x1

    const-string/jumbo v10, "vnd.android.cursor.item/phone_v2"

    aput-object v10, v14, v12

    const-string/jumbo v11, "vnd.android.cursor.item/rcs_data"

    const/4 v10, 0x2

    aput-object v11, v14, v10

    .line 846
    .end local v7    # "selArgs":[Ljava/lang/String;
    .local v14, "selArgs":[Ljava/lang/String;
    const/4 v7, 0x0

    .line 847
    .local v7, "rawIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/16 v18, 0x0

    .line 848
    .local v18, "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v10, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/4 v0, 0x2

    move-object/from16 v22, v11

    move-object v11, v5

    move v0, v12

    move-object v12, v6

    move v0, v13

    move-object/from16 v13, v17

    move-object v0, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v20

    invoke-virtual/range {v10 .. v16}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v10

    .local v10, "cursor":Landroid/database/Cursor;
    const/4 v11, 0x0

    .line 850
    if-nez v10, :cond_2

    .line 851
    :try_start_0
    const-string/jumbo v12, "putCapabilityToContactDB: cursor is null"

    invoke-static {v0, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 880
    if-eqz v10, :cond_1

    invoke-static {v11, v10}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 852
    :cond_1
    return-void

    .line 848
    :catchall_0
    move-exception v0

    move-object/from16 v23, v5

    move-object/from16 v16, v6

    move-object/from16 v12, v18

    move-object v5, v0

    goto/16 :goto_9

    .line 855
    :cond_2
    :try_start_1
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v12

    .line 856
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 858
    .end local v18    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_2
    invoke-interface {v10}, Landroid/database/Cursor;->getCount()I

    move-result v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-lez v13, :cond_7

    .line 859
    :goto_1
    :try_start_3
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_6

    .line 860
    const/4 v13, 0x0

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 861
    .local v15, "rawContactId":Ljava/lang/String;
    const/4 v13, 0x1

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v18, v16

    .line 862
    .local v18, "mimeType":Ljava/lang/String;
    const/4 v13, 0x2

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v19, v16

    .line 863
    .local v19, "longFeatures":Ljava/lang/String;
    const/4 v13, 0x3

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v21, v20

    .line 865
    .local v21, "longAvailableFeatures":Ljava/lang/String;
    const/4 v13, 0x4

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 867
    .local v13, "normalizedPhoneNumber":Ljava/lang/String;
    move-object/from16 v11, v18

    .end local v18    # "mimeType":Ljava/lang/String;
    .local v11, "mimeType":Ljava/lang/String;
    if-eqz v11, :cond_5

    .line 868
    move-object/from16 v23, v5

    move-object/from16 v5, v22

    .end local v5    # "remoteUri":Landroid/net/Uri;
    .local v23, "remoteUri":Landroid/net/Uri;
    :try_start_4
    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_4

    .line 869
    invoke-static {v13, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_3

    .line 870
    invoke-interface {v12, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 871
    move-object/from16 v22, v5

    move-object/from16 v5, v19

    .end local v19    # "longFeatures":Ljava/lang/String;
    .local v5, "longFeatures":Ljava/lang/String;
    invoke-interface {v8, v15, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    move-object/from16 v18, v5

    move-object/from16 v5, v21

    .end local v21    # "longAvailableFeatures":Ljava/lang/String;
    .local v5, "longAvailableFeatures":Ljava/lang/String;
    .local v18, "longFeatures":Ljava/lang/String;
    invoke-interface {v9, v15, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 869
    .end local v5    # "longAvailableFeatures":Ljava/lang/String;
    .end local v18    # "longFeatures":Ljava/lang/String;
    .restart local v19    # "longFeatures":Ljava/lang/String;
    .restart local v21    # "longAvailableFeatures":Ljava/lang/String;
    :cond_3
    move-object/from16 v22, v5

    move-object/from16 v18, v19

    move-object/from16 v5, v21

    .end local v19    # "longFeatures":Ljava/lang/String;
    .end local v21    # "longAvailableFeatures":Ljava/lang/String;
    .restart local v5    # "longAvailableFeatures":Ljava/lang/String;
    .restart local v18    # "longFeatures":Ljava/lang/String;
    goto :goto_2

    .line 875
    .end local v5    # "longAvailableFeatures":Ljava/lang/String;
    .end local v18    # "longFeatures":Ljava/lang/String;
    .restart local v19    # "longFeatures":Ljava/lang/String;
    .restart local v21    # "longAvailableFeatures":Ljava/lang/String;
    :cond_4
    move-object/from16 v22, v5

    move-object/from16 v18, v19

    move-object/from16 v5, v21

    .end local v19    # "longFeatures":Ljava/lang/String;
    .end local v21    # "longAvailableFeatures":Ljava/lang/String;
    .restart local v5    # "longAvailableFeatures":Ljava/lang/String;
    .restart local v18    # "longFeatures":Ljava/lang/String;
    invoke-interface {v7, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    .line 848
    .end local v5    # "longAvailableFeatures":Ljava/lang/String;
    .end local v11    # "mimeType":Ljava/lang/String;
    .end local v13    # "normalizedPhoneNumber":Ljava/lang/String;
    .end local v15    # "rawContactId":Ljava/lang/String;
    .end local v18    # "longFeatures":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v5, v0

    move-object/from16 v16, v6

    goto/16 :goto_9

    .line 867
    .end local v23    # "remoteUri":Landroid/net/Uri;
    .local v5, "remoteUri":Landroid/net/Uri;
    .restart local v11    # "mimeType":Ljava/lang/String;
    .restart local v13    # "normalizedPhoneNumber":Ljava/lang/String;
    .restart local v15    # "rawContactId":Ljava/lang/String;
    .restart local v19    # "longFeatures":Ljava/lang/String;
    .restart local v21    # "longAvailableFeatures":Ljava/lang/String;
    :cond_5
    move-object/from16 v23, v5

    move-object/from16 v18, v19

    move-object/from16 v5, v21

    .line 878
    .end local v5    # "remoteUri":Landroid/net/Uri;
    .end local v11    # "mimeType":Ljava/lang/String;
    .end local v13    # "normalizedPhoneNumber":Ljava/lang/String;
    .end local v15    # "rawContactId":Ljava/lang/String;
    .end local v19    # "longFeatures":Ljava/lang/String;
    .end local v21    # "longAvailableFeatures":Ljava/lang/String;
    .restart local v23    # "remoteUri":Landroid/net/Uri;
    :goto_2
    move-object/from16 v5, v23

    const/4 v11, 0x0

    goto :goto_1

    .line 859
    .end local v23    # "remoteUri":Landroid/net/Uri;
    .restart local v5    # "remoteUri":Landroid/net/Uri;
    :cond_6
    move-object/from16 v23, v5

    .end local v5    # "remoteUri":Landroid/net/Uri;
    .restart local v23    # "remoteUri":Landroid/net/Uri;
    goto :goto_3

    .line 848
    .end local v23    # "remoteUri":Landroid/net/Uri;
    .restart local v5    # "remoteUri":Landroid/net/Uri;
    :catchall_2
    move-exception v0

    move-object/from16 v23, v5

    move-object v5, v0

    move-object/from16 v16, v6

    .end local v5    # "remoteUri":Landroid/net/Uri;
    .restart local v23    # "remoteUri":Landroid/net/Uri;
    goto/16 :goto_9

    .line 858
    .end local v23    # "remoteUri":Landroid/net/Uri;
    .restart local v5    # "remoteUri":Landroid/net/Uri;
    :cond_7
    move-object/from16 v23, v5

    .line 880
    .end local v5    # "remoteUri":Landroid/net/Uri;
    .restart local v23    # "remoteUri":Landroid/net/Uri;
    :goto_3
    const/4 v5, 0x0

    invoke-static {v5, v10}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 882
    .end local v10    # "cursor":Landroid/database/Cursor;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "putCapabilityToContactDB: rawIdList = "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, ", rawIdList_rcs = "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 885
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_8

    .line 886
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->checkCapability(Lcom/sec/ims/options/Capabilities;)I

    move-result v5

    const/4 v10, -0x1

    if-ne v5, v10, :cond_8

    .line 887
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/options/CapabilityStorage;->deleteFromContactDB(Ljava/lang/String;)V

    .line 888
    return-void

    .line 891
    :cond_8
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/sec/internal/ims/util/Mno;->fromSim(Landroid/content/Context;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v5

    .line 892
    .local v5, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 893
    .local v11, "rawId":Ljava/lang/String;
    if-eqz p4, :cond_9

    .line 894
    invoke-direct {v1, v11, v2, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->updateToContactDB(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;)V

    move-object/from16 v16, v6

    move-object/from16 v20, v10

    move-object v10, v11

    move-object v6, v12

    goto/16 :goto_7

    .line 895
    :cond_9
    sget-object v13, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    const-string v15, "N,"

    move-object/from16 v16, v6

    .end local v6    # "prj":[Ljava/lang/String;
    .local v16, "prj":[Ljava/lang/String;
    const-string v6, ","

    if-eq v5, v13, :cond_b

    sget-object v13, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v5, v13, :cond_b

    invoke-virtual {v5}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v13

    if-eqz v13, :cond_a

    goto :goto_5

    :cond_a
    move-object/from16 v20, v10

    move-object v10, v11

    goto/16 :goto_6

    :cond_b
    :goto_5
    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_d

    .line 896
    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual/range {p3 .. p3}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v18

    move-object/from16 v20, v10

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    .line 897
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "putCapabilityToContactDB: capex(longFeatures) is different with contact db = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 898
    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 897
    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 900
    move-object/from16 v18, v11

    .end local v11    # "rawId":Ljava/lang/String;
    .local v18, "rawId":Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v10

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 899
    const v10, 0x12040004

    invoke-static {v10, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 901
    move-object/from16 v10, v18

    .end local v18    # "rawId":Ljava/lang/String;
    .local v10, "rawId":Ljava/lang/String;
    invoke-direct {v1, v10, v2, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->updateToContactDB(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;)V

    move-object v6, v12

    goto/16 :goto_7

    .line 896
    .end local v10    # "rawId":Ljava/lang/String;
    .restart local v11    # "rawId":Ljava/lang/String;
    :cond_c
    move-object v10, v11

    .end local v11    # "rawId":Ljava/lang/String;
    .restart local v10    # "rawId":Ljava/lang/String;
    goto :goto_6

    .line 895
    .end local v10    # "rawId":Ljava/lang/String;
    .restart local v11    # "rawId":Ljava/lang/String;
    :cond_d
    move-object/from16 v20, v10

    move-object v10, v11

    .line 902
    .end local v11    # "rawId":Ljava/lang/String;
    .restart local v10    # "rawId":Ljava/lang/String;
    :goto_6
    sget-object v11, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-ne v5, v11, :cond_f

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_f

    .line 903
    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual/range {p3 .. p3}, Lcom/sec/ims/options/Capabilities;->getAvailableFeatures()J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e

    .line 904
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "putCapabilityToContactDB: capex(availableFeatures) is different with contact db = "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 905
    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 904
    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 907
    move-object v6, v12

    .end local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v6, "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual/range {p3 .. p3}, Lcom/sec/ims/options/Capabilities;->getAvailableFeatures()J

    move-result-wide v11

    invoke-virtual {v13, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 906
    const v12, 0x12040005

    invoke-static {v12, v11}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 908
    invoke-direct {v1, v10, v2, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->updateToContactDB(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;)V

    goto :goto_7

    .line 903
    .end local v6    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_e
    move-object v6, v12

    .end local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v6    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_7

    .line 902
    .end local v6    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_f
    move-object v6, v12

    .line 910
    .end local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v6    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_7
    invoke-interface {v7, v10}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 911
    .end local v10    # "rawId":Ljava/lang/String;
    move-object v12, v6

    move-object/from16 v6, v16

    move-object/from16 v10, v20

    goto/16 :goto_4

    .line 912
    .end local v16    # "prj":[Ljava/lang/String;
    .local v6, "prj":[Ljava/lang/String;
    .restart local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_10
    move-object/from16 v16, v6

    move-object v6, v12

    .end local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v6, "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v16    # "prj":[Ljava/lang/String;
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 913
    .restart local v10    # "rawId":Ljava/lang/String;
    invoke-direct {v1, v10, v2, v3, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->insertToContactDB(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;)V

    .line 914
    .end local v10    # "rawId":Ljava/lang/String;
    goto :goto_8

    .line 915
    :cond_11
    return-void

    .line 848
    .end local v16    # "prj":[Ljava/lang/String;
    .end local v23    # "remoteUri":Landroid/net/Uri;
    .local v5, "remoteUri":Landroid/net/Uri;
    .local v6, "prj":[Ljava/lang/String;
    .local v10, "cursor":Landroid/database/Cursor;
    .restart local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_3
    move-exception v0

    move-object/from16 v23, v5

    move-object/from16 v16, v6

    move-object v6, v12

    move-object v5, v0

    .end local v5    # "remoteUri":Landroid/net/Uri;
    .end local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v6, "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v16    # "prj":[Ljava/lang/String;
    .restart local v23    # "remoteUri":Landroid/net/Uri;
    goto :goto_9

    .end local v16    # "prj":[Ljava/lang/String;
    .end local v23    # "remoteUri":Landroid/net/Uri;
    .restart local v5    # "remoteUri":Landroid/net/Uri;
    .local v6, "prj":[Ljava/lang/String;
    .local v18, "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_4
    move-exception v0

    move-object/from16 v23, v5

    move-object/from16 v16, v6

    move-object v5, v0

    move-object/from16 v12, v18

    .end local v5    # "remoteUri":Landroid/net/Uri;
    .end local v6    # "prj":[Ljava/lang/String;
    .end local v7    # "rawIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v8    # "rcsFeatures":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v9    # "rcsAvailableFeatures":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v10    # "cursor":Landroid/database/Cursor;
    .end local v14    # "selArgs":[Ljava/lang/String;
    .end local v17    # "sel":Ljava/lang/String;
    .end local v18    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .end local p1    # "phoneNumber":Ljava/lang/String;
    .end local p2    # "normalizedNumber":Ljava/lang/String;
    .end local p3    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local p4    # "isNotifyUpdated":Z
    :goto_9
    :try_start_5
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 880
    .restart local v7    # "rawIdList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v8    # "rcsFeatures":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v9    # "rcsAvailableFeatures":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v10    # "cursor":Landroid/database/Cursor;
    .restart local v12    # "rawIdList_rcs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v14    # "selArgs":[Ljava/lang/String;
    .restart local v16    # "prj":[Ljava/lang/String;
    .restart local v17    # "sel":Ljava/lang/String;
    .restart local v23    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .restart local p1    # "phoneNumber":Ljava/lang/String;
    .restart local p2    # "normalizedNumber":Ljava/lang/String;
    .restart local p3    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local p4    # "isNotifyUpdated":Z
    :catchall_5
    move-exception v0

    move-object v6, v0

    if-eqz v10, :cond_12

    invoke-static {v5, v10}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_12
    throw v6
.end method

.method private remove(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 6
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 282
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "remove: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Capabilities"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityStorage"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 285
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    const-string/jumbo v2, "uri=?"

    .line 286
    .local v2, "where":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "capabilities"

    invoke-virtual {p1, v4, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 287
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v2    # "where":Ljava/lang/String;
    goto :goto_0

    .line 288
    :cond_0
    return-void
.end method

.method private setIsKor()V
    .locals 3

    .line 352
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 353
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 354
    const-string v1, "CapabilityStorage"

    const-string/jumbo v2, "setIsKor: true"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mIsKor:Z

    .line 357
    :cond_0
    return-void
.end method

.method private update(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 8
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Lcom/sec/ims/options/Capabilities;",
            ">;)V"
        }
    .end annotation

    .line 291
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 293
    .local v0, "values":Landroid/content/ContentValues;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "update: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Capabilities"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CapabilityStorage"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/options/Capabilities;

    .line 296
    .local v2, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 298
    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/options/CapabilityStorage;->fillCapexInfo(Landroid/content/ContentValues;Lcom/sec/ims/options/Capabilities;)V

    .line 300
    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getId()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    const-string v5, "capabilities"

    if-ltz v3, :cond_0

    .line 301
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "_id="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/ims/options/Capabilities;->getId()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 302
    .local v3, "where":Ljava/lang/String;
    invoke-virtual {p1, v5, v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 303
    .end local v3    # "where":Ljava/lang/String;
    goto :goto_1

    .line 304
    :cond_0
    invoke-virtual {p1, v5, v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 305
    .local v3, "id":J
    invoke-virtual {v2, v3, v4}, Lcom/sec/ims/options/Capabilities;->setId(J)V

    .line 307
    .end local v2    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v3    # "id":J
    :goto_1
    goto :goto_0

    .line 308
    :cond_1
    return-void
.end method

.method private updateToContactDB(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;)V
    .locals 11
    .param p1, "rawContactId"    # Ljava/lang/String;
    .param p2, "phoneNumber"    # Ljava/lang/String;
    .param p3, "capex"    # Lcom/sec/ims/options/Capabilities;

    .line 918
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/options/CapabilityStorage;->checkCapability(Lcom/sec/ims/options/Capabilities;)I

    move-result v0

    .line 920
    .local v0, "cap":I
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 921
    .local v1, "capa":Ljava/lang/String;
    invoke-virtual {p3}, Lcom/sec/ims/options/Capabilities;->getTimestamp()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    .line 922
    .local v2, "time":Ljava/lang/String;
    invoke-virtual {p3}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    .line 923
    .local v3, "longFeatures":Ljava/lang/String;
    invoke-virtual {p3}, Lcom/sec/ims/options/Capabilities;->getAvailableFeatures()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    .line 925
    .local v4, "longAvailableFeatures":Ljava/lang/String;
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 926
    .local v5, "values":Landroid/content/ContentValues;
    const-string v6, "data3"

    invoke-virtual {v5, v6, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 927
    const-string v6, "data4"

    invoke-virtual {v5, v6, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 928
    const-string v6, "data5"

    invoke-virtual {v5, v6, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 929
    const-string v6, "data6"

    invoke-virtual {v5, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 931
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updateToContactDB: phoneNumber : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", longFeatures = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", longAvailableFeatures = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "CapabilityStorage"

    invoke-static {v7, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 935
    sget-object v6, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v6}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v6

    .line 937
    .local v6, "remoteUri":Landroid/net/Uri;
    nop

    .line 938
    invoke-static {v6}, Landroid/content/ContentProviderOperation;->newUpdate(Landroid/net/Uri;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 939
    invoke-virtual {v7, v5}, Landroid/content/ContentProviderOperation$Builder;->withValues(Landroid/content/ContentValues;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object p1, v8, v9

    const/4 v9, 0x1

    aput-object p2, v8, v9

    const/4 v9, 0x2

    const-string/jumbo v10, "vnd.android.cursor.item/rcs_data"

    aput-object v10, v8, v9

    .line 940
    const-string/jumbo v9, "raw_contact_id = ? AND data1 = ? AND mimetype = ?"

    invoke-virtual {v7, v9, v8}, Landroid/content/ContentProviderOperation$Builder;->withSelection(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/ContentProviderOperation$Builder;

    move-result-object v7

    .line 946
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation$Builder;->build()Landroid/content/ContentProviderOperation;

    move-result-object v7

    .line 947
    .local v7, "op":Landroid/content/ContentProviderOperation;
    sget-object v8, Lcom/sec/internal/ims/options/CapabilityStorage;->mUpdater:Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;

    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->tryPut(Landroid/content/ContentProviderOperation;)V

    .line 948
    return-void
.end method


# virtual methods
.method public deleteNonRcsDataFromContactDB()V
    .locals 7

    .line 1008
    const-string v0, "CapabilityStorage"

    const-string v1, "deleteNonRcsDataFromContactDB:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1009
    const/4 v1, 0x0

    .line 1010
    .local v1, "numRows":I
    sget-object v2, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v2

    .line 1012
    .local v2, "remoteUri":Landroid/net/Uri;
    const-string v3, "(data5 = ? OR data5 = ?) AND mimetype_id = (SELECT _id FROM mimetypes WHERE mimetype = ?)"

    .line 1015
    .local v3, "sel":Ljava/lang/String;
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    .line 1016
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const/4 v5, 0x2

    const-string/jumbo v6, "vnd.android.cursor.item/rcs_data"

    aput-object v6, v4, v5

    .line 1019
    .local v4, "selArgs":[Ljava/lang/String;
    :try_start_0
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v2, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v5

    .line 1026
    :goto_0
    goto :goto_1

    .line 1023
    :catch_0
    move-exception v5

    .line 1024
    .local v5, "e":Landroid/database/sqlite/SQLiteException;
    const-string v6, "deleteNonRcsDataFromContactDB: SQLiteException"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1025
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteException;->printStackTrace()V

    goto :goto_1

    .line 1020
    .end local v5    # "e":Landroid/database/sqlite/SQLiteException;
    :catch_1
    move-exception v5

    .line 1021
    .local v5, "e":Ljava/lang/IllegalArgumentException;
    const-string v6, "deleteNonRcsDataFromContactDB: IllegalArgumentException"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1022
    invoke-virtual {v5}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .end local v5    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_0

    .line 1027
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "deleteNonRcsDataFromContactDB: deleted rows = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1028
    const v0, 0x12040002

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "N,"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1029
    return-void
.end method

.method public getAmountCapabilities()I
    .locals 5

    .line 169
    const/4 v0, 0x0

    .line 171
    .local v0, "ret":I
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 175
    .local v1, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    const/4 v3, 0x0

    const-string v4, "capabilities"

    invoke-virtual {v2, v4, v1, v3, v3}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->getCursor(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 176
    .local v2, "cursor":Landroid/database/Cursor;
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v0

    .line 177
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->safeClose(Ljava/io/Closeable;)V

    .line 179
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAmountCapabilities: Total "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " capabilities records"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CapabilityStorage"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    return v0
.end method

.method public getAmountRcsCapabilities()I
    .locals 7

    .line 184
    const/4 v0, 0x0

    .line 186
    .local v0, "ret":I
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 189
    .local v1, "projection":[Ljava/lang/String;
    const-string v2, "avail_features <> ? AND avail_features <> ? AND avail_features <> ?"

    .line 192
    .local v2, "selection":Ljava/lang/String;
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    .line 193
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    .line 194
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v3, v5

    sget v4, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I

    .line 195
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    .line 198
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    const-string v5, "capabilities"

    invoke-virtual {v4, v5, v1, v2, v3}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->getCursor(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 200
    .local v4, "cursor":Landroid/database/Cursor;
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v0

    .line 201
    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->safeClose(Ljava/io/Closeable;)V

    .line 203
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getAmountRcsCapabilities: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " RCS capabilities records"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CapabilityStorage"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return v0
.end method

.method public load()V
    .locals 17

    .line 360
    move-object/from16 v1, p0

    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mPhoneId:I

    const-string v2, "CapabilityStorage"

    const-string v3, "load"

    invoke-static {v2, v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 361
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/CapabilityStorage;->setIsKor()V

    .line 363
    const-string v4, "_id"

    const-string v5, "contact_id"

    const-string/jumbo v6, "uri"

    const-string v7, "available"

    const-string/jumbo v8, "timestamp"

    const-string v9, "display_name"

    const-string v10, "number"

    const-string/jumbo v11, "phone_id"

    const-string v12, "features"

    const-string v13, "avail_features"

    const-string v14, "ext_features"

    const-string/jumbo v15, "presence_support"

    const-string v16, "legacy_latching"

    filled-new-array/range {v4 .. v16}, [Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 379
    .local v3, "projection":[Ljava/lang/String;
    const/4 v4, 0x0

    .line 380
    .local v4, "cursor":Landroid/database/Cursor;
    const-string/jumbo v5, "phone_id = ?"

    .line 381
    .local v5, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    iget v7, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mPhoneId:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v6, v8

    .line 383
    .local v6, "selectionArg":[Ljava/lang/String;
    :try_start_0
    iget-object v7, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    const-string v9, "capabilities"

    invoke-virtual {v7, v9, v3, v5, v6}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->getCursor(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    move-object v4, v7

    .line 384
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loading "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " capabilities record."

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v7

    if-lez v7, :cond_4

    .line 386
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    .line 388
    :cond_0
    new-instance v7, Lcom/sec/ims/options/Capabilities;

    const-string/jumbo v9, "uri"

    .line 390
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 389
    invoke-static {v9}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    const-string v9, "number"

    .line 391
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-string v9, "contact_id"

    .line 392
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-string v9, "_id"

    .line 393
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    int-to-long v13, v9

    const-string v9, "display_name"

    .line 394
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move-object v9, v7

    invoke-direct/range {v9 .. v15}, Lcom/sec/ims/options/Capabilities;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 397
    .local v7, "capex":Lcom/sec/ims/options/Capabilities;
    const-string v9, "features"

    .line 398
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 397
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-virtual {v7, v9, v10}, Lcom/sec/ims/options/Capabilities;->setFeatures(J)V

    .line 399
    const-string v9, "avail_features"

    .line 400
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 399
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-virtual {v7, v9, v10}, Lcom/sec/ims/options/Capabilities;->setAvailableFeatures(J)V

    .line 401
    const-string/jumbo v9, "phone_id"

    .line 402
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 401
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-virtual {v7, v9}, Lcom/sec/ims/options/Capabilities;->setPhoneId(I)V

    .line 406
    new-instance v9, Ljava/util/Date;

    const-string/jumbo v10, "timestamp"

    .line 407
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 406
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v9}, Lcom/sec/ims/options/Capabilities;->setTimestamp(Ljava/util/Date;)V

    .line 408
    const-string/jumbo v9, "presence_support"

    .line 409
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 408
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    if-ne v9, v0, :cond_1

    move v9, v0

    goto :goto_0

    :cond_1
    move v9, v8

    :goto_0
    invoke-virtual {v7, v9}, Lcom/sec/ims/options/Capabilities;->setPresenceSupport(Z)V

    .line 410
    const-string v9, "available"

    .line 411
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 410
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    if-ne v9, v0, :cond_2

    move v9, v0

    goto :goto_1

    :cond_2
    move v9, v8

    :goto_1
    invoke-virtual {v7, v9}, Lcom/sec/ims/options/Capabilities;->setAvailiable(Z)V

    .line 412
    const-string v9, "legacy_latching"

    .line 413
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 412
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    if-ne v9, v0, :cond_3

    move v9, v0

    goto :goto_2

    :cond_3
    move v9, v8

    :goto_2
    invoke-virtual {v7, v9}, Lcom/sec/ims/options/Capabilities;->setLegacyLatching(Z)V

    .line 415
    iget-object v9, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v9, v7}, Lcom/sec/internal/ims/options/CapabilitiesCache;->add(Lcom/sec/ims/options/Capabilities;)V

    .line 416
    .end local v7    # "capex":Lcom/sec/ims/options/Capabilities;
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v7, :cond_0

    .line 421
    :cond_4
    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    .line 418
    :catch_0
    move-exception v0

    .line 419
    .local v0, "e":Landroid/database/SQLException;
    :try_start_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "persist: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 421
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    :goto_3
    iget-object v0, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->safeClose(Ljava/io/Closeable;)V

    .line 422
    nop

    .line 424
    const-string v0, "load done."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    return-void

    .line 421
    :goto_4
    iget-object v2, v1, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->safeClose(Ljava/io/Closeable;)V

    throw v0
.end method

.method public persist()V
    .locals 11

    .line 208
    const-string/jumbo v0, "persist: SQLException: "

    const-string/jumbo v1, "persist: SQLiteDiskIOException: "

    const-string v2, "CapabilityStorage"

    const-string/jumbo v3, "persist: start"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getUpdatedUriList()Ljava/util/List;

    move-result-object v3

    .line 211
    .local v3, "urisToUpdate":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v4}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getTrashedUriList()Ljava/util/List;

    move-result-object v4

    .line 212
    .local v4, "urisToDelete":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 214
    .local v5, "capListToUpdate":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/options/Capabilities;>;"
    const/4 v6, 0x0

    .line 216
    .local v6, "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_0
    iget-object v7, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_6

    move-object v6, v7

    .line 220
    nop

    .line 223
    :try_start_1
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0

    .line 230
    :goto_0
    goto :goto_1

    .line 228
    :catch_0
    move-exception v7

    .line 229
    .local v7, "e":Landroid/database/SQLException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 226
    .end local v7    # "e":Landroid/database/SQLException;
    :catch_1
    move-exception v7

    .line 227
    .local v7, "e":Landroid/database/sqlite/SQLiteException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "persist: SQLiteException: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v7    # "e":Landroid/database/sqlite/SQLiteException;
    goto :goto_0

    .line 224
    :catch_2
    move-exception v7

    .line 225
    .local v7, "e":Landroid/database/sqlite/SQLiteDatabaseLockedException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "persist: SQLiteDatabaseLockedException: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabaseLockedException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v7    # "e":Landroid/database/sqlite/SQLiteDatabaseLockedException;
    goto :goto_0

    .line 233
    :goto_1
    if-eqz v3, :cond_2

    :try_start_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_2

    .line 234
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/util/ImsUri;

    .line 235
    .local v8, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v9, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mCapabilitiesCache:Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v9

    .line 236
    .local v9, "capex":Lcom/sec/ims/options/Capabilities;
    if-eqz v9, :cond_0

    .line 237
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 239
    :cond_0
    const-string/jumbo v10, "persist: not found in cache."

    invoke-static {v2, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    .end local v8    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v9    # "capex":Lcom/sec/ims/options/Capabilities;
    :goto_3
    goto :goto_2

    .line 242
    :cond_1
    invoke-direct {p0, v6, v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->update(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    goto :goto_4

    .line 255
    :catchall_0
    move-exception v0

    goto/16 :goto_a

    .line 252
    :catch_3
    move-exception v1

    goto :goto_6

    .line 250
    :catch_4
    move-exception v0

    goto :goto_7

    .line 248
    :catch_5
    move-exception v0

    goto :goto_8

    .line 244
    :cond_2
    :goto_4
    if-eqz v4, :cond_3

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-lez v7, :cond_3

    .line 245
    invoke-direct {p0, v6, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->remove(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 247
    :cond_3
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 255
    nop

    :goto_5
    invoke-direct {p0, v6}, Lcom/sec/internal/ims/options/CapabilityStorage;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 256
    goto :goto_9

    .line 253
    .local v1, "e":Landroid/database/SQLException;
    :goto_6
    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    nop

    .end local v1    # "e":Landroid/database/SQLException;
    goto :goto_5

    .line 251
    .local v0, "e":Landroid/database/sqlite/SQLiteFullException;
    :goto_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "persist: SQLiteFullException: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteFullException;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    nop

    .end local v0    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_5

    .line 249
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    :goto_8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 255
    nop

    .end local v0    # "e":Landroid/database/sqlite/SQLiteDiskIOException;
    goto :goto_5

    .line 258
    :goto_9
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->safeClose(Ljava/io/Closeable;)V

    .line 259
    const-string/jumbo v0, "persist: end"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    return-void

    .line 255
    :goto_a
    invoke-direct {p0, v6}, Lcom/sec/internal/ims/options/CapabilityStorage;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 217
    :catch_6
    move-exception v0

    .line 218
    .restart local v0    # "e":Landroid/database/sqlite/SQLiteDiskIOException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    return-void
.end method

.method public persistToContactDB(Lcom/sec/ims/options/Capabilities;Z)V
    .locals 11
    .param p1, "capex"    # Lcom/sec/ims/options/Capabilities;
    .param p2, "isNotifyUpdated"    # Z

    .line 630
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mIsKor:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mNeedResetRcsData:Z

    if-eqz v0, :cond_0

    .line 631
    iput-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mNeedResetRcsData:Z

    .line 632
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityStorage;->deleteAllRcsDataFromContactDB()V

    .line 634
    :cond_0
    const-string v0, "CapabilityStorage"

    if-nez p1, :cond_1

    .line 635
    const-string/jumbo v1, "persistToContactDB: capex is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    return-void

    .line 639
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "persistToContactDB: isNotifyUpdated "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 641
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v2

    iput v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mUserId:I

    .line 644
    invoke-virtual {p1}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v2

    .line 645
    .local v2, "normalizedNumber":Ljava/lang/String;
    iget v3, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "persistToContactDB: normalizedNumber = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 647
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Landroid/provider/ContactsContract;->AUTHORITY_URI:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "/phone_lookup/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 650
    .local v3, "phoneLookupUri":Landroid/net/Uri;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v10

    .line 651
    .local v10, "remoteUri":Landroid/net/Uri;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "persistToContactDB: remoteUri = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "number"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v10

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .local v4, "cursor":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 657
    if-nez v4, :cond_3

    .line 658
    :try_start_1
    const-string/jumbo v1, "persistToContactDB: fail to read contact db"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 675
    if-eqz v4, :cond_2

    :try_start_2
    invoke-static {v5, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 659
    :cond_2
    return-void

    .line 661
    :cond_3
    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v6

    if-nez v6, :cond_4

    .line 662
    const-string/jumbo v1, "persistToContactDB: no contact found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 675
    :try_start_4
    invoke-static {v5, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 663
    return-void

    .line 666
    :cond_4
    :try_start_5
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 667
    .local v6, "phoneNumberList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 668
    invoke-interface {v4, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 669
    .local v7, "phoneNumber":Ljava/lang/String;
    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 670
    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 671
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "persistToContactDB: phoneNumber = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    invoke-direct {p0, v7, v2, p1, p2}, Lcom/sec/internal/ims/options/CapabilityStorage;->putCapabilityToContactDB(Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/options/Capabilities;Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 675
    .end local v6    # "phoneNumberList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "phoneNumber":Ljava/lang/String;
    :cond_6
    :try_start_6
    invoke-static {v5, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 683
    .end local v4    # "cursor":Landroid/database/Cursor;
    nop

    .line 684
    return-void

    .line 653
    .restart local v4    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v2    # "normalizedNumber":Ljava/lang/String;
    .end local v3    # "phoneLookupUri":Landroid/net/Uri;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local v10    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .end local p1    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local p2    # "isNotifyUpdated":Z
    :try_start_7
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 675
    .restart local v2    # "normalizedNumber":Ljava/lang/String;
    .restart local v3    # "phoneLookupUri":Landroid/net/Uri;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local v10    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .restart local p1    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local p2    # "isNotifyUpdated":Z
    :catchall_1
    move-exception v5

    if-eqz v4, :cond_7

    :try_start_8
    invoke-static {v1, v4}, Lcom/sec/internal/ims/options/CapabilityStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v2    # "normalizedNumber":Ljava/lang/String;
    .end local v3    # "phoneLookupUri":Landroid/net/Uri;
    .end local v10    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .end local p1    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local p2    # "isNotifyUpdated":Z
    :cond_7
    throw v5
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 679
    .end local v4    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "normalizedNumber":Ljava/lang/String;
    .restart local v3    # "phoneLookupUri":Landroid/net/Uri;
    .restart local v10    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityStorage;
    .restart local p1    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local p2    # "isNotifyUpdated":Z
    :catch_0
    move-exception v1

    .line 680
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    const-string/jumbo v4, "persistToContactDB: SQLiteDiskIOException"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDiskIOException;->printStackTrace()V

    .line 682
    return-void

    .line 675
    .end local v1    # "e":Landroid/database/sqlite/SQLiteDiskIOException;
    :catch_1
    move-exception v1

    .line 676
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v4, "persistToContactDB: IllegalArgumentException"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 678
    return-void
.end method

.method public reset()V
    .locals 5

    .line 263
    const-string v0, "CapabilityStorage"

    const-string/jumbo v1, "reset:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    const/4 v1, 0x0

    .line 267
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    move-object v1, v2

    .line 268
    const-string v2, "capabilities"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    nop

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mDbHelper:Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/CapabilityStorage$DatabaseHelper;->safeClose(Ljava/io/Closeable;)V

    .line 276
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mIsKor:Z

    if-eqz v0, :cond_0

    .line 277
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage;->mNeedResetRcsData:Z

    .line 279
    :cond_0
    return-void

    .line 269
    :catch_0
    move-exception v2

    .line 270
    .local v2, "e":Landroid/database/sqlite/SQLiteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "reset: SQLiteException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    return-void
.end method
