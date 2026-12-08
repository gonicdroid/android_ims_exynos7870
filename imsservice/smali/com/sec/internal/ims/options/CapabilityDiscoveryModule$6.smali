.class Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;
.super Ljava/lang/Object;
.source "CapabilityDiscoveryModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->processCallStateChanged(ILjava/util/concurrent/CopyOnWriteArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field final synthetic val$calls:Ljava/util/concurrent/CopyOnWriteArrayList;

.field final synthetic val$phoneId:I


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/concurrent/CopyOnWriteArrayList;I)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1021
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iput-object p2, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$calls:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput p3, p0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 33

    .line 1024
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1025
    .local v1, "nConnectedCalls":I
    iget-object v2, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$calls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1026
    .local v3, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1027
    add-int/lit8 v1, v1, 0x1

    .line 1029
    .end local v3    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_0
    goto :goto_0

    .line 1031
    :cond_1
    const/4 v2, 0x0

    .line 1032
    .local v2, "nPrevConnectedCalls":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1033
    .local v3, "activeCalls":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;>;"
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v4

    iget v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1034
    iget-object v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v4}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v4

    iget v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v3, v4

    check-cast v3, Ljava/util/List;

    .line 1036
    :cond_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1037
    .local v5, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1038
    add-int/lit8 v2, v2, 0x1

    .line 1040
    .end local v5    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :cond_3
    goto :goto_1

    .line 1041
    :cond_4
    iget v4, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "processCallStateChanged: nConnectedCalls="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " nPrevConnectedCalls="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CapabilityDiscModule"

    invoke-static {v6, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1044
    const-string v4, ""

    .line 1045
    .local v4, "extFeature":Ljava/lang/String;
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$700(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v5

    iget v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/options/Capabilities;

    .line 1046
    .local v5, "ownCap":Lcom/sec/ims/options/Capabilities;
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v7

    iget v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "Activate content share features."

    const-string v9, "Disconnected call: "

    const-string v10, ", current: "

    const-string/jumbo v11, "prev: "

    const-string v12, "Deactivate content share features."

    if-eqz v7, :cond_16

    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Lcom/sec/internal/ims/util/PhoneIdKeyMap;

    move-result-object v7

    iget v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-virtual {v7, v15}, Lcom/sec/internal/ims/util/PhoneIdKeyMap;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/CapabilityConfig;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/CapabilityConfig;->usePresence()Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1047
    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$800(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v23, v5

    move-object/from16 v25, v8

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    goto/16 :goto_a

    :cond_6
    :goto_2
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1048
    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v7

    iget v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v7, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_15

    sget-wide v13, Lcom/sec/ims/options/Capabilities;->FEATURE_CALL_SERVICE:J

    .line 1049
    invoke-virtual {v5, v13, v14}, Lcom/sec/ims/options/Capabilities;->hasAnyFeature(J)Z

    move-result v13

    if-eqz v13, :cond_14

    .line 1050
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->getFeature()J

    move-result-wide v13

    .line 1051
    .local v13, "features":J
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v16

    if-nez v16, :cond_7

    .line 1052
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->getExtFeature()Ljava/util/List;

    move-result-object v7

    const-string v15, ","

    invoke-static {v15, v7}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    .line 1054
    :cond_7
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v7, v7, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v15}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v15

    move-object/from16 v23, v5

    .end local v5    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .local v23, "ownCap":Lcom/sec/ims/options/Capabilities;
    iget v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v15, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/ims/ImsRegistration;

    invoke-virtual {v5}, Lcom/sec/ims/ImsRegistration;->getImsProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    iget-object v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 1055
    invoke-static {v15}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2100(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)I

    move-result v15

    move-object/from16 v24, v9

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    .line 1054
    move-object/from16 v25, v8

    const/4 v8, 0x0

    invoke-interface {v7, v5, v15, v8, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getServiceForNetwork(Lcom/sec/ims/settings/ImsProfile;IZI)Ljava/util/Set;

    move-result-object v5

    .line 1057
    .local v5, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7, v13, v14, v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2200(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;JLjava/util/Set;)J

    move-result-wide v13

    .line 1058
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$calls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1059
    .local v7, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v8, v7, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v15, v3, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    move-result-object v8

    .line 1060
    .local v8, "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v6, v15}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1061
    if-nez v8, :cond_a

    .line 1063
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v15

    if-eqz v15, :cond_8

    const/4 v15, 0x1

    if-ne v1, v15, :cond_8

    .line 1064
    iget-object v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v15}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v15

    move-object/from16 v26, v5

    .end local v5    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v26, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    move-object/from16 v27, v9

    iget-object v9, v7, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    aput-object v9, v15, v5

    .line 1065
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v9, v7, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    iget v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    move-object/from16 v17, v5

    move-object/from16 v18, v9

    move-wide/from16 v19, v13

    move/from16 v21, v15

    move-object/from16 v22, v4

    invoke-static/range {v17 .. v22}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;JILjava/lang/String;)V

    .line 1066
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 1067
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v15, 0x0

    invoke-virtual {v5, v9, v15}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    .line 1068
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v9, v7, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v9}, Lcom/sec/internal/ims/util/UriUtil;->parseNumber(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2602(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    move-wide/from16 v31, v13

    goto/16 :goto_7

    .line 1063
    .end local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v5    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_8
    move-object/from16 v26, v5

    move-object/from16 v27, v9

    .line 1069
    .end local v5    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v5, 0x1

    if-le v1, v5, :cond_9

    .line 1071
    invoke-static {v6, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v5

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/16 v16, 0x0

    aput-object v16, v5, v9

    .line 1073
    move-object v5, v7

    .end local v7    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .local v5, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v7, v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    sget v15, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v15, v15

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    int-to-long v10, v15

    and-long/2addr v10, v13

    sget v15, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    not-int v15, v15

    move-object/from16 v30, v12

    move-wide/from16 v31, v13

    .end local v13    # "features":J
    .local v31, "features":J
    int-to-long v12, v15

    and-long/2addr v10, v12

    sget-wide v12, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    not-long v12, v12

    and-long/2addr v10, v12

    sget-wide v12, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    not-long v12, v12

    and-long v19, v10, v12

    iget v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    move-object/from16 v17, v9

    move-object/from16 v18, v7

    move/from16 v21, v10

    move-object/from16 v22, v4

    invoke-static/range {v17 .. v22}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;JILjava/lang/String;)V

    .line 1078
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 1079
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    goto/16 :goto_7

    .line 1069
    .end local v5    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v31    # "features":J
    .restart local v7    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .restart local v13    # "features":J
    :cond_9
    move-object v5, v7

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    move-wide/from16 v31, v13

    .end local v7    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v13    # "features":J
    .restart local v5    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .restart local v31    # "features":J
    goto/16 :goto_7

    .line 1083
    .end local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v31    # "features":J
    .local v5, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v7    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .restart local v13    # "features":J
    :cond_a
    move-object/from16 v26, v5

    move-object v5, v7

    move-object/from16 v27, v9

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    move-wide/from16 v31, v13

    .end local v7    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v13    # "features":J
    .local v5, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .restart local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v31    # "features":J
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_c

    const/4 v7, 0x1

    if-le v2, v7, :cond_b

    goto :goto_4

    :cond_b
    move-object/from16 v9, v25

    goto :goto_5

    :cond_c
    const/4 v7, 0x1

    .line 1084
    :goto_4
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v9

    if-eqz v9, :cond_d

    if-ne v1, v7, :cond_d

    .line 1085
    move-object/from16 v9, v25

    invoke-static {v6, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1086
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v7

    iget v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    iget-object v11, v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    aput-object v11, v7, v10

    .line 1087
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v10, v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    iget v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    move-object/from16 v17, v7

    move-object/from16 v18, v10

    move-wide/from16 v19, v31

    move/from16 v21, v11

    move-object/from16 v22, v4

    invoke-static/range {v17 .. v22}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;JILjava/lang/String;)V

    .line 1088
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 1089
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v11, 0x0

    invoke-virtual {v7, v10, v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    .line 1090
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v10, v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v10}, Lcom/sec/internal/ims/util/UriUtil;->parseNumber(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2602(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    goto :goto_6

    .line 1084
    :cond_d
    move-object/from16 v9, v25

    .line 1091
    :goto_5
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_e

    const/4 v7, 0x1

    if-ne v2, v7, :cond_e

    .line 1092
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v10

    if-eqz v10, :cond_f

    if-gt v1, v7, :cond_f

    .line 1093
    :cond_e
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-nez v7, :cond_10

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_10

    const/4 v7, 0x1

    if-le v1, v7, :cond_10

    .line 1094
    :cond_f
    move-object/from16 v10, v30

    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1095
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v7

    iget v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v12, 0x0

    aput-object v12, v7, v11

    .line 1096
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v12, v5, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    sget v13, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    not-int v13, v13

    int-to-long v13, v13

    and-long v13, v31, v13

    sget v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    not-int v7, v7

    move-object/from16 v25, v9

    int-to-long v9, v7

    and-long/2addr v9, v13

    sget-wide v13, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    not-long v13, v13

    and-long/2addr v9, v13

    sget-wide v13, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    not-long v13, v13

    and-long v19, v9, v13

    iget v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    move-object/from16 v17, v11

    move-object/from16 v18, v12

    move/from16 v21, v7

    move-object/from16 v22, v4

    invoke-static/range {v17 .. v22}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2500(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/lang/String;JILjava/lang/String;)V

    .line 1100
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-virtual {v7, v9}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 1101
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v9, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v10, 0x0

    invoke-virtual {v7, v9, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    goto :goto_6

    .line 1093
    :cond_10
    move-object/from16 v25, v9

    .line 1103
    :goto_6
    invoke-interface {v3, v8}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1105
    .end local v5    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v8    # "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :goto_7
    move-object/from16 v5, v26

    move-object/from16 v9, v27

    move-object/from16 v10, v28

    move-object/from16 v11, v29

    move-object/from16 v12, v30

    move-wide/from16 v13, v31

    const/4 v8, 0x0

    goto/16 :goto_3

    .line 1108
    .end local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v31    # "features":J
    .local v5, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v13    # "features":J
    :cond_11
    move-object/from16 v26, v5

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    move-wide/from16 v31, v13

    .end local v5    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v13    # "features":J
    .restart local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v31    # "features":J
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1109
    .local v8, "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, v24

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1110
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_12

    const/4 v7, 0x1

    if-ne v2, v7, :cond_12

    .line 1111
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v7

    iget v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v11, 0x0

    aput-object v11, v7, v10

    .line 1112
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-virtual {v11, v10}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->updateOwnCapabilities(I)V

    .line 1113
    iget-object v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v12, 0x0

    invoke-virtual {v10, v11, v12}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->setOwnCapabilities(IZ)V

    goto :goto_9

    .line 1110
    :cond_12
    const/4 v12, 0x0

    .line 1115
    .end local v8    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :goto_9
    move-object/from16 v24, v9

    goto :goto_8

    .line 1108
    :cond_13
    move-object/from16 v9, v24

    goto :goto_a

    .line 1049
    .end local v23    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .end local v26    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v31    # "features":J
    .local v5, "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_14
    move-object/from16 v23, v5

    move-object/from16 v25, v8

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    .end local v5    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .restart local v23    # "ownCap":Lcom/sec/ims/options/Capabilities;
    goto :goto_a

    .line 1048
    .end local v23    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .restart local v5    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_15
    move-object/from16 v23, v5

    move-object/from16 v25, v8

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    .end local v5    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .restart local v23    # "ownCap":Lcom/sec/ims/options/Capabilities;
    goto :goto_a

    .line 1046
    .end local v23    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .restart local v5    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :cond_16
    move-object/from16 v23, v5

    move-object/from16 v25, v8

    move-object/from16 v28, v10

    move-object/from16 v29, v11

    move-object/from16 v30, v12

    .line 1118
    .end local v5    # "ownCap":Lcom/sec/ims/options/Capabilities;
    .restart local v23    # "ownCap":Lcom/sec/ims/options/Capabilities;
    :goto_a
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$1600(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v5

    iget v8, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_22

    .line 1119
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    const/4 v8, 0x1

    invoke-static {v5, v8}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2702(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Z)Z

    .line 1121
    const-string v5, "mImsRegInfo: null"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1122
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$calls:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1123
    .restart local v8    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    iget-object v10, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    iget-object v11, v8, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    invoke-static {v10, v3, v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2300(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    move-result-object v10

    .line 1124
    .local v10, "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v12, v29

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v13, v28

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v11}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1125
    if-nez v10, :cond_18

    .line 1127
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v11

    if-eqz v11, :cond_17

    const/4 v11, 0x1

    if-ne v1, v11, :cond_17

    .line 1128
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v11

    iget v14, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    iget-object v7, v8, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    aput-object v7, v11, v14

    move-object/from16 v11, v25

    move-object/from16 v14, v30

    goto/16 :goto_f

    .line 1127
    :cond_17
    move-object/from16 v11, v25

    move-object/from16 v14, v30

    goto :goto_f

    .line 1131
    :cond_18
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_1a

    const/4 v7, 0x1

    if-le v2, v7, :cond_19

    goto :goto_c

    :cond_19
    move-object/from16 v11, v25

    goto :goto_d

    :cond_1a
    const/4 v7, 0x1

    .line 1132
    :goto_c
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v11

    if-eqz v11, :cond_1b

    if-ne v1, v7, :cond_1b

    .line 1133
    move-object/from16 v11, v25

    invoke-static {v6, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1134
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v7

    iget v14, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    iget-object v15, v8, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->mNumber:Ljava/lang/String;

    aput-object v15, v7, v14

    move-object/from16 v14, v30

    goto :goto_e

    .line 1132
    :cond_1b
    move-object/from16 v11, v25

    .line 1135
    :goto_d
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_1c

    const/4 v7, 0x1

    if-ne v2, v7, :cond_1c

    .line 1136
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v14

    if-eqz v14, :cond_1d

    if-gt v1, v7, :cond_1d

    .line 1137
    :cond_1c
    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-nez v7, :cond_1e

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_1e

    const/4 v7, 0x1

    if-le v1, v7, :cond_1e

    .line 1138
    :cond_1d
    move-object/from16 v14, v30

    invoke-static {v6, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1139
    iget-object v7, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v7}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v7

    iget v15, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/16 v16, 0x0

    aput-object v16, v7, v15

    goto :goto_e

    .line 1137
    :cond_1e
    move-object/from16 v14, v30

    .line 1141
    :goto_e
    invoke-interface {v3, v10}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1143
    .end local v8    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    .end local v10    # "prev":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :goto_f
    move-object/from16 v25, v11

    move-object/from16 v29, v12

    move-object/from16 v28, v13

    move-object/from16 v30, v14

    goto/16 :goto_b

    .line 1146
    :cond_1f
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_10
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_22

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;

    .line 1147
    .restart local v8    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1148
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;->isConnected()Z

    move-result v10

    if-eqz v10, :cond_21

    const/4 v10, 0x1

    if-ne v2, v10, :cond_20

    .line 1149
    iget-object v11, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v11}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2400(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)[Ljava/lang/String;

    move-result-object v11

    iget v12, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    const/4 v7, 0x0

    aput-object v7, v11, v12

    goto :goto_11

    .line 1148
    :cond_20
    const/4 v7, 0x0

    goto :goto_11

    :cond_21
    const/4 v7, 0x0

    const/4 v10, 0x1

    .line 1151
    .end local v8    # "call":Lcom/sec/internal/ims/imsservice/CallStateTracker$Call;
    :goto_11
    goto :goto_10

    .line 1154
    :cond_22
    iget-object v3, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$calls:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1155
    iget-object v5, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->this$0:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->access$2000(Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;)Ljava/util/Map;

    move-result-object v5

    iget v6, v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule$6;->val$phoneId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1156
    return-void
.end method
