.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processUpdateCapabilities(Ljava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;IZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$availFeatures:J

.field final synthetic val$extFeature:Ljava/lang/String;

.field final synthetic val$isTokenUsed:Z

.field final synthetic val$lastSeen:I

.field final synthetic val$paidList:Ljava/util/List;

.field final synthetic val$phoneId:I

.field final synthetic val$pidf:Ljava/lang/String;

.field final synthetic val$result:Lcom/sec/internal/ims/options/CapExResult;

.field final synthetic val$uris:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;ILjava/util/List;JLcom/sec/internal/ims/options/CapExResult;Ljava/lang/String;ILjava/util/List;ZLjava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 2943
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    iput-object p3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$uris:Ljava/util/List;

    iput-wide p4, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$availFeatures:J

    iput-object p6, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$result:Lcom/sec/internal/ims/options/CapExResult;

    iput-object p7, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$pidf:Ljava/lang/String;

    iput p8, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$lastSeen:I

    iput-object p9, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$paidList:Ljava/util/List;

    iput-boolean p10, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$isTokenUsed:Z

    iput-object p11, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$extFeature:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 36

    .line 2946
    move-object/from16 v1, p0

    const-string v2, ""

    const/4 v0, 0x0

    .line 2947
    .local v0, "hasCapChanged":Z
    const/4 v3, 0x0

    .line 2948
    .local v3, "expCapInfoExpiry":I
    iget-object v4, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v4

    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v4}, Lcom/sec/internal/ims/options/CapabilityConfig;->getIsSupportExpCapInfoExpiry()Z

    move-result v4

    .line 2949
    .local v4, "isSupportExpCapInfoExpiry":Z
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2950
    .local v5, "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2951
    .local v6, "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v7, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$uris:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/util/ImsUri;

    .line 2952
    .local v8, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v9, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v9

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/util/UriGenerator;->normalize(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2953
    .end local v8    # "uri":Lcom/sec/ims/util/ImsUri;
    goto :goto_0

    .line 2955
    :cond_0
    iget v7, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "processUpdateCapabilities,run, normalizedUris "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "CapabilityDiscModule"

    invoke-static {v9, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2956
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/ims/util/ImsUri;

    .line 2957
    .restart local v8    # "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v11, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v11

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v11

    .line 2959
    .local v11, "capex":Lcom/sec/ims/options/Capabilities;
    iget v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-static {v12}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v12

    iget-wide v13, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$availFeatures:J

    iget-object v15, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$result:Lcom/sec/internal/ims/options/CapExResult;

    invoke-interface {v12, v11, v13, v14, v15}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->updateAvailableFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J

    move-result-wide v14

    .line 2962
    .local v14, "updatedAvailFeatures":J
    iget v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-static {v12}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v12

    iget-object v13, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$result:Lcom/sec/internal/ims/options/CapExResult;

    invoke-interface {v12, v11, v14, v15, v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->updateFeatures(Lcom/sec/ims/options/Capabilities;JLcom/sec/internal/ims/options/CapExResult;)J

    move-result-wide v12

    .line 2964
    .local v12, "features":J
    iget v10, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-static {v10}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v10

    move/from16 v19, v3

    .end local v3    # "expCapInfoExpiry":I
    .local v19, "expCapInfoExpiry":I
    iget-object v3, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$result:Lcom/sec/internal/ims/options/CapExResult;

    move-object/from16 v26, v7

    iget-object v7, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 2965
    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v7

    move-wide/from16 v16, v12

    .end local v12    # "features":J
    .local v16, "features":J
    iget v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->getCapCacheExpiry()J

    move-result-wide v20

    .line 2964
    move-wide/from16 v27, v16

    .end local v16    # "features":J
    .local v27, "features":J
    move-object v12, v10

    move-object v13, v3

    move-wide/from16 v29, v14

    .end local v14    # "updatedAvailFeatures":J
    .local v29, "updatedAvailFeatures":J
    move-object v14, v11

    move-wide/from16 v15, v27

    move-wide/from16 v17, v20

    invoke-interface/range {v12 .. v18}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->needCapabilitiesUpdate(Lcom/sec/internal/ims/options/CapExResult;Lcom/sec/ims/options/Capabilities;JJ)Z

    move-result v3

    if-nez v3, :cond_1

    .line 2966
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2967
    move/from16 v3, v19

    move-object/from16 v7, v26

    goto :goto_1

    .line 2969
    :cond_1
    if-eqz v11, :cond_2

    if-eqz v4, :cond_2

    .line 2970
    iget-object v3, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v7, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    move-wide/from16 v13, v27

    .end local v27    # "features":J
    .local v13, "features":J
    invoke-static {v3, v11, v13, v14, v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/options/Capabilities;JI)I

    move-result v3

    .end local v19    # "expCapInfoExpiry":I
    .restart local v3    # "expCapInfoExpiry":I
    goto :goto_2

    .line 2969
    .end local v3    # "expCapInfoExpiry":I
    .end local v13    # "features":J
    .restart local v19    # "expCapInfoExpiry":I
    .restart local v27    # "features":J
    :cond_2
    move-wide/from16 v13, v27

    .line 2977
    .end local v27    # "features":J
    .restart local v13    # "features":J
    move/from16 v3, v19

    .end local v19    # "expCapInfoExpiry":I
    .restart local v3    # "expCapInfoExpiry":I
    :goto_2
    iget-object v7, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v10, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v7

    iget-object v10, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$result:Lcom/sec/internal/ims/options/CapExResult;

    sget-object v12, Lcom/sec/internal/ims/options/CapExResult;->POLLING_SUCCESS:Lcom/sec/internal/ims/options/CapExResult;

    const/4 v15, 0x1

    if-ne v10, v12, :cond_3

    move/from16 v17, v15

    goto :goto_3

    :cond_3
    const/16 v17, 0x0

    :goto_3
    iget-object v10, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$pidf:Ljava/lang/String;

    iget v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$lastSeen:I

    move/from16 v27, v4

    move-object/from16 v28, v5

    .end local v4    # "isSupportExpCapInfoExpiry":Z
    .end local v5    # "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v27, "isSupportExpCapInfoExpiry":Z
    .local v28, "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    int-to-long v4, v12

    new-instance v21, Ljava/util/Date;

    invoke-direct/range {v21 .. v21}, Ljava/util/Date;-><init>()V

    iget-object v12, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$paidList:Ljava/util/List;

    move-object/from16 v31, v6

    .end local v6    # "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v31, "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-boolean v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$isTokenUsed:Z

    move-object/from16 v32, v2

    iget-object v2, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$extFeature:Ljava/lang/String;

    move-object/from16 v33, v11

    .end local v11    # "capex":Lcom/sec/ims/options/Capabilities;
    .local v33, "capex":Lcom/sec/ims/options/Capabilities;
    move-object v11, v7

    move-object v7, v12

    move-object v12, v8

    move-wide/from16 v34, v13

    .end local v13    # "features":J
    .local v34, "features":J
    move-wide/from16 v15, v29

    move-object/from16 v18, v10

    move-wide/from16 v19, v4

    move-object/from16 v22, v7

    move/from16 v23, v6

    move-object/from16 v24, v2

    move/from16 v25, v3

    invoke-virtual/range {v11 .. v25}, Lcom/sec/internal/ims/options/CapabilitiesCache;->update(Lcom/sec/ims/util/ImsUri;JJZLjava/lang/String;JLjava/util/Date;Ljava/util/List;ZLjava/lang/String;I)Z

    move-result v2

    or-int/2addr v2, v0

    .line 2980
    .end local v0    # "hasCapChanged":Z
    .local v2, "hasCapChanged":Z
    iget v0, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processUpdateCapabilities: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_4
    const/4 v5, 0x0

    :goto_4
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " is updated, features: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2981
    invoke-static/range {v34 .. v35}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", hasCapChanged: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2980
    invoke-static {v9, v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2982
    const v0, 0x12010005

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toStringLimit()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :cond_5
    const-string/jumbo v6, "xx"

    :goto_5
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v34 .. v35}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$availFeatures:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2985
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsGateConfig;->isGateEnabled()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2986
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v0

    .line 2987
    .local v0, "util":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    invoke-static {v8}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_2

    move-object/from16 v5, v32

    :try_start_1
    invoke-virtual {v0, v4, v5}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v4

    .line 2988
    .local v4, "phoneNumber":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    sget-object v6, Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;->NATIONAL:Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;

    .line 2989
    invoke-virtual {v0, v4, v6}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->format(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 2991
    .local v6, "nationalNumber":Ljava/lang/String;
    const-string v7, "%02d"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    .line 2992
    invoke-virtual {v4}, Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;->getCountryCode()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x0

    aput-object v11, v10, v12

    .line 2991
    invoke-static {v7, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 2993
    .local v7, "countryCode":Ljava/lang/String;
    const-string v10, "OFF"

    .line 2994
    .local v10, "capOnOff":Ljava/lang/String;
    sget v11, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I
    :try_end_1
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_1 .. :try_end_1} :catch_1

    int-to-long v11, v11

    move-wide/from16 v13, v29

    .end local v29    # "updatedAvailFeatures":J
    .local v13, "updatedAvailFeatures":J
    :try_start_2
    invoke-static {v13, v14, v11, v12}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v11

    if-nez v11, :cond_6

    sget v11, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_SERVICE:I

    int-to-long v11, v11

    .line 2995
    invoke-static {v13, v14, v11, v12}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 2996
    :cond_6
    const-string v11, "ON"

    move-object v10, v11

    .line 2999
    :cond_7
    const-string v11, "GATE"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "<GATE-M>IPME_CAPABILITY_"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "_+"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "</GATE-M>"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/sec/internal/ims/util/IMSLog;->g(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    .line 3002
    .end local v0    # "util":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    .end local v4    # "phoneNumber":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    .end local v6    # "nationalNumber":Ljava/lang/String;
    .end local v7    # "countryCode":Ljava/lang/String;
    .end local v10    # "capOnOff":Ljava/lang/String;
    :catch_0
    move-exception v0

    goto :goto_7

    .end local v13    # "updatedAvailFeatures":J
    .restart local v29    # "updatedAvailFeatures":J
    :catch_1
    move-exception v0

    move-wide/from16 v13, v29

    goto :goto_7

    .line 2985
    :cond_8
    move-wide/from16 v13, v29

    move-object/from16 v5, v32

    .line 3004
    .end local v29    # "updatedAvailFeatures":J
    .restart local v13    # "updatedAvailFeatures":J
    :goto_6
    goto :goto_8

    .line 3002
    .end local v13    # "updatedAvailFeatures":J
    .restart local v29    # "updatedAvailFeatures":J
    :catch_2
    move-exception v0

    move-wide/from16 v13, v29

    move-object/from16 v5, v32

    .line 3003
    .end local v29    # "updatedAvailFeatures":J
    .local v0, "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    .restart local v13    # "updatedAvailFeatures":J
    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to parse uri : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 3005
    .end local v0    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    .end local v8    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v13    # "updatedAvailFeatures":J
    .end local v33    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v34    # "features":J
    :goto_8
    move v0, v2

    move-object v2, v5

    move-object/from16 v7, v26

    move/from16 v4, v27

    move-object/from16 v5, v28

    move-object/from16 v6, v31

    goto/16 :goto_1

    .line 3007
    .end local v2    # "hasCapChanged":Z
    .end local v27    # "isSupportExpCapInfoExpiry":Z
    .end local v28    # "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v31    # "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v0, "hasCapChanged":Z
    .local v4, "isSupportExpCapInfoExpiry":Z
    .restart local v5    # "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v6, "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :cond_9
    move/from16 v19, v3

    move/from16 v27, v4

    move-object/from16 v28, v5

    move-object/from16 v31, v6

    .end local v3    # "expCapInfoExpiry":I
    .end local v4    # "isSupportExpCapInfoExpiry":Z
    .end local v5    # "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v6    # "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v19    # "expCapInfoExpiry":I
    .restart local v27    # "isSupportExpCapInfoExpiry":Z
    .restart local v28    # "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v31    # "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v2, v28

    move-object/from16 v3, v31

    .end local v28    # "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local v31    # "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v2, "expiredList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .local v3, "normalizedUris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v3, v2}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 3008
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_b

    .line 3009
    iget-object v4, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 3010
    .local v4, "capex":Lcom/sec/ims/options/Capabilities;
    if-eqz v4, :cond_b

    .line 3011
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v5

    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_ROLE:J

    invoke-static {v5, v6, v7, v8}, Lcom/sec/internal/ims/config/ImsUtil;->hasFeature(JJ)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 3012
    invoke-static {}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->getInstance()Lcom/sec/internal/ims/options/BotServiceIdTranslator;

    move-result-object v5

    iget-object v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$uris:Ljava/util/List;

    const/4 v7, 0x0

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/options/BotServiceIdTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 3013
    .local v5, "botServiceId":Ljava/lang/String;
    invoke-virtual {v4, v5}, Lcom/sec/ims/options/Capabilities;->setBotServiceId(Ljava/lang/String;)V

    .line 3015
    .end local v5    # "botServiceId":Ljava/lang/String;
    :cond_a
    iget-object v5, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v6, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$8;->val$phoneId:I

    invoke-virtual {v5, v3, v4, v6}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->notifyCapabilitiesChanged(Ljava/util/List;Lcom/sec/ims/options/Capabilities;I)V

    .line 3018
    .end local v4    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_b
    return-void
.end method
