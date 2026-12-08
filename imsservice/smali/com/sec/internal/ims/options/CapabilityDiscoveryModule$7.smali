.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processContactChanged(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$initial:Z


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 2239
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput-boolean p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->val$initial:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 22

    .line 2242
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v1, v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/options/ContactCache;->getContacts()Ljava/util/Map;

    move-result-object v1

    .line 2243
    .local v1, "contacts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    iget-boolean v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->val$initial:Z

    .line 2244
    .local v2, "isPollRequired":Z
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v3

    .line 2246
    .local v3, "phoneId":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processContactChanged: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " contacts."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "CapabilityDiscModule"

    invoke-static {v6, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2247
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CapabilityDiscModule: processContactChanged: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 2248
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x12010000

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 2250
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 2251
    .local v4, "current":Ljava/util/Date;
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/Contact;

    .line 2253
    .local v7, "contact":Lcom/sec/internal/ims/options/Contact;
    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getContactNumberList()Ljava/util/ArrayList;

    move-result-object v9

    .line 2254
    .local v9, "numberList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/options/Contact$ContactNumber;>;"
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/options/Contact$ContactNumber;

    .line 2256
    .local v11, "cn":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    invoke-virtual {v11}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNumber()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_0

    invoke-virtual {v11}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNumber()Ljava/lang/String;

    move-result-object v12

    const-string v13, "*"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 2257
    const/4 v12, 0x0

    .local v12, "teluri":Lcom/sec/ims/util/ImsUri;
    goto :goto_2

    .line 2258
    .end local v12    # "teluri":Lcom/sec/ims/util/ImsUri;
    :cond_0
    invoke-virtual {v11}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNormalizedNumber()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_1

    .line 2259
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "tel:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNormalizedNumber()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    .restart local v12    # "teluri":Lcom/sec/ims/util/ImsUri;
    goto :goto_2

    .line 2261
    .end local v12    # "teluri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v12

    invoke-virtual {v11}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNumber()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13, v8}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v12

    .line 2264
    .restart local v12    # "teluri":Lcom/sec/ims/util/ImsUri;
    :goto_2
    iget-object v13, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v13, v12, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;I)Z

    move-result v13

    if-eqz v13, :cond_2

    goto/16 :goto_4

    .line 2269
    :cond_2
    if-eqz v12, :cond_6

    .line 2270
    iget-object v13, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v13, v13, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    .line 2271
    iget-object v13, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v13, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v13

    invoke-virtual {v13, v12}, Lcom/sec/internal/ims/options/CapabilitiesCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v20

    .line 2272
    .local v20, "capex":Lcom/sec/ims/options/Capabilities;
    if-nez v20, :cond_3

    .line 2273
    new-instance v21, Lcom/sec/ims/options/Capabilities;

    .line 2274
    invoke-static {v12}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getId()Ljava/lang/String;

    move-result-object v16

    const-wide/16 v17, -0x1

    .line 2275
    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getName()Ljava/lang/String;

    move-result-object v19

    move-object/from16 v13, v21

    move-object v14, v12

    invoke-direct/range {v13 .. v19}, Lcom/sec/ims/options/Capabilities;-><init>(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 2276
    .end local v20    # "capex":Lcom/sec/ims/options/Capabilities;
    .local v13, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v13}, Lcom/sec/ims/options/Capabilities;->resetFeatures()V

    .line 2277
    invoke-virtual {v13, v3}, Lcom/sec/ims/options/Capabilities;->setPhoneId(I)V

    .line 2278
    iget-object v14, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v14, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v14

    invoke-virtual {v14, v13}, Lcom/sec/internal/ims/options/CapabilitiesCache;->add(Lcom/sec/ims/options/Capabilities;)V

    move-object/from16 v20, v13

    goto :goto_3

    .line 2279
    .end local v13    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v20    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_3
    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_4

    .line 2280
    iget-object v13, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v13, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v13

    .line 2281
    invoke-static {v12}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v14

    .line 2282
    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getName()Ljava/lang/String;

    move-result-object v8

    .line 2280
    invoke-virtual {v13, v12, v14, v15, v8}, Lcom/sec/internal/ims/options/CapabilitiesCache;->updateContactInfo(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2284
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v8

    invoke-virtual {v8, v12}, Lcom/sec/internal/ims/options/CapabilitiesCache;->persistCachedUri(Lcom/sec/ims/util/ImsUri;)V

    .line 2296
    :goto_3
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v13, 0x1

    invoke-static {v8, v12, v13, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;ZI)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 2297
    const/4 v2, 0x1

    goto :goto_5

    .line 2285
    :cond_4
    invoke-virtual/range {v20 .. v20}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    .line 2286
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v8

    .line 2287
    invoke-static {v12}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v13

    .line 2288
    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact;->getName()Ljava/lang/String;

    move-result-object v15

    .line 2286
    invoke-virtual {v8, v12, v13, v14, v15}, Lcom/sec/internal/ims/options/CapabilitiesCache;->updateContactInfo(Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2254
    .end local v11    # "cn":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    .end local v12    # "teluri":Lcom/sec/ims/util/ImsUri;
    .end local v20    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_5
    :goto_4
    const/4 v8, 0x1

    goto/16 :goto_1

    .line 2301
    :cond_6
    :goto_5
    const/4 v8, 0x1

    goto/16 :goto_1

    .line 2302
    .end local v7    # "contact":Lcom/sec/internal/ims/options/Contact;
    .end local v9    # "numberList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/options/Contact$ContactNumber;>;"
    :cond_7
    goto/16 :goto_0

    .line 2303
    :cond_8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "processContactChanged: updatePollList done, "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v7, v7, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 2304
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " contacts added"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2303
    invoke-static {v6, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 2305
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "CapabilityDiscModule<"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ">: processContactChanged: updatePollList done, "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v9, v9, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    .line 2306
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2305
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 2308
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v5, v5, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v5}, Lcom/sec/internal/ims/options/ContactCache;->getAndFlushRemovedNumbers()Ljava/util/List;

    move-result-object v5

    .line 2309
    .local v5, "removedNumbers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "processContactChanged: removed numbers "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v3, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 2310
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 2312
    .local v7, "removedUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 2313
    .local v9, "number":Ljava/lang/String;
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v11, v9, v12}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    .line 2314
    .local v11, "uri":Lcom/sec/ims/util/ImsUri;
    if-eqz v11, :cond_9

    .line 2315
    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2316
    iget-object v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v12, v11, v10, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;ZI)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 2317
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "processContactChanged: updatePollList, removed uri = "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2320
    .end local v9    # "number":Ljava/lang/String;
    .end local v11    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_9
    goto :goto_6

    .line 2322
    :cond_a
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_b

    .line 2323
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilitiesCache(I)Lcom/sec/internal/ims/options/CapabilitiesCache;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/options/CapabilitiesCache;->remove(Ljava/util/List;)V

    .line 2324
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_b

    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v8}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v8

    if-eqz v8, :cond_b

    .line 2325
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v8, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mPresenceModule:Lcom/sec/internal/ims/presence/PresenceModule;

    invoke-virtual {v8, v7, v3}, Lcom/sec/internal/ims/presence/PresenceModule;->removePresenceCache(Ljava/util/List;I)V

    .line 2329
    :cond_b
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v8, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    if-nez v2, :cond_c

    .line 2330
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Z

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_c

    .line 2331
    const-string/jumbo v8, "processContactChanged: Device added an contact when RCS offline. need to poll"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2332
    const/4 v2, 0x1

    .line 2333
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3502(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z

    .line 2341
    :cond_c
    if-nez v2, :cond_d

    .line 2342
    const-string/jumbo v8, "processContactChanged: isPollRequired is false."

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2343
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v6, v6, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/options/ContactCache;->setThrottleContactSync(Z)V

    .line 2344
    return-void

    .line 2346
    :cond_d
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v8, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mUrisToRequestList:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_e

    .line 2347
    const-string/jumbo v8, "processContactChanged: No URI to request."

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2348
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v6, v6, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mContactList:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/options/ContactCache;->setThrottleContactSync(Z)V

    .line 2349
    return-void

    .line 2351
    :cond_e
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_10

    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v8}, Lcom/sec/internal/ims/options/CapabilityConfig;->isDisableInitialScan()Z

    move-result v8

    if-eqz v8, :cond_10

    .line 2352
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-eq v8, v9, :cond_f

    .line 2353
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManager()Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v9, :cond_10

    .line 2354
    :cond_f
    const-string/jumbo v8, "processContactChanged: Address book scan disabled."

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2355
    return-void

    .line 2357
    :cond_10
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v8, v4, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/Date;I)Z

    move-result v8

    if-eqz v8, :cond_12

    .line 2358
    const-string/jumbo v8, "processContactChanged: polling already in progress"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2359
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v8, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mThrottledIntent:Landroid/app/PendingIntent;

    if-nez v8, :cond_11

    .line 2360
    const-string/jumbo v8, "processContactChanged: posting delayed poll event"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2361
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 2362
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    .line 2361
    const/4 v9, 0x1

    invoke-virtual {v6, v9, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 2362
    invoke-static {v9, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)J

    move-result-wide v9

    .line 2361
    invoke-virtual {v6, v8, v9, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 2364
    :cond_11
    return-void

    .line 2367
    :cond_12
    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v8, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_13

    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v8, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mControl:Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;

    invoke-interface {v8, v3}, Lcom/sec/internal/ims/options/ICapabilityExchangeControl;->isReadyToRequest(I)Z

    move-result v8

    if-eqz v8, :cond_13

    iget-object v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->isRunning()Z

    move-result v8

    if-eqz v8, :cond_13

    .line 2368
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->removeMessages(I)V

    .line 2369
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 2370
    invoke-static {v9, v3}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;I)J

    move-result-wide v9

    .line 2369
    invoke-virtual {v6, v8, v9, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_7

    .line 2372
    :cond_13
    const-string/jumbo v8, "processContactChanged: new contact was added but RCS not work"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2373
    iget-object v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$7;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v8, 0x1

    invoke-static {v6, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$3502(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z

    .line 2375
    :goto_7
    return-void
.end method
