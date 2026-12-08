.class public Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;
.super Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;
.source "GlobalSettingsRepoEur.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoBase;-><init>(Landroid/content/Context;I)V

    .line 46
    const-class v0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    .line 50
    return-void
.end method


# virtual methods
.method public loadGlobalSettingsFromJson(ZLjava/lang/String;Ljava/lang/String;ILandroid/content/ContentValues;)V
    .locals 27
    .param p1, "hasSIM"    # Z
    .param p2, "mnoname"    # Ljava/lang/String;
    .param p3, "mvnoname"    # Ljava/lang/String;
    .param p4, "cscImsSettings"    # I
    .param p5, "mnoinfo"    # Landroid/content/ContentValues;

    .line 55
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "loadGlobalSettings: mnoname="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ",  mvnoname="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 57
    if-eqz v3, :cond_18

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_f

    .line 61
    :cond_0
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 63
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v0, 0x3

    if-ne v5, v0, :cond_1

    .line 64
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mMobilityUpdate:Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;

    invoke-virtual {v0}, Lcom/sec/internal/ims/settings/ImsSimMobilityUpdate;->loadMobilityGlobalSettings()Z

    .line 69
    :cond_1
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const-string v9, " getResources : globalsettings.json"

    invoke-static {v0, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 70
    const/4 v8, 0x0

    .line 76
    .local v8, "inputStream":Ljava/io/InputStream;
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v9, 0x7f050000

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v8, v0

    .line 77
    :try_start_1
    new-instance v0, Lcom/google/gson/JsonParser;

    invoke-direct {v0}, Lcom/google/gson/JsonParser;-><init>()V

    move-object v9, v0

    .line 78
    .local v9, "parser":Lcom/google/gson/JsonParser;
    new-instance v0, Lcom/google/gson/stream/JsonReader;

    new-instance v10, Ljava/io/BufferedReader;

    new-instance v11, Ljava/io/InputStreamReader;

    invoke-direct {v11, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v10, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v0, v10}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    move-object v10, v0

    .line 79
    .local v10, "reader":Lcom/google/gson/stream/JsonReader;
    invoke-virtual {v9, v10}, Lcom/google/gson/JsonParser;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;

    move-result-object v0

    move-object v11, v0

    .line 80
    .local v11, "element":Lcom/google/gson/JsonElement;
    invoke-virtual {v10}, Lcom/google/gson/stream/JsonReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    if-eqz v8, :cond_2

    .line 87
    :try_start_2
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 90
    :goto_0
    goto :goto_1

    .line 88
    :catch_0
    move-exception v0

    move-object v12, v0

    move-object v0, v12

    .line 89
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e1":Ljava/io/IOException;
    goto :goto_0

    .line 94
    :cond_2
    :goto_1
    invoke-virtual {v11}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    .line 96
    .local v0, "object":Lcom/google/gson/JsonObject;
    const-string v12, "defaultsetting"

    invoke-virtual {v0, v12}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v12

    .line 97
    .local v12, "defaultElement":Lcom/google/gson/JsonElement;
    invoke-virtual {v12}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v13

    if-eqz v13, :cond_3

    .line 98
    iget-object v13, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const-string v15, "load: No default setting."

    invoke-static {v13, v14, v15}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 99
    return-void

    .line 102
    :cond_3
    const-string v13, "nohitsetting"

    invoke-virtual {v0, v13}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v13

    .line 103
    .local v13, "nohitElement":Lcom/google/gson/JsonElement;
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-eqz v14, :cond_4

    .line 104
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v14, v13}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyNohitSettingUpdate(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v13

    .line 105
    iget-object v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v14, v12}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->applyDefaultSettingUpdate(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v12

    .line 108
    :cond_4
    const-string v14, "globalsetting"

    invoke-virtual {v0, v14}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v14

    .line 109
    .local v14, "globalSettingsArray":Lcom/google/gson/JsonArray;
    invoke-static {v14}, Lcom/sec/internal/ims/config/ImsUtil;->isValidJsonElement(Lcom/google/gson/JsonElement;)Z

    move-result v15

    if-nez v15, :cond_5

    .line 110
    iget-object v15, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v16, v0

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .local v16, "object":Lcom/google/gson/JsonObject;
    iget v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    move-object/from16 v17, v8

    .end local v8    # "inputStream":Ljava/io/InputStream;
    .local v17, "inputStream":Ljava/io/InputStream;
    const-string v8, "load: parse failed."

    invoke-static {v15, v0, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 111
    return-void

    .line 114
    .end local v16    # "object":Lcom/google/gson/JsonObject;
    .end local v17    # "inputStream":Ljava/io/InputStream;
    .restart local v0    # "object":Lcom/google/gson/JsonObject;
    .restart local v8    # "inputStream":Ljava/io/InputStream;
    :cond_5
    move-object/from16 v16, v0

    move-object/from16 v17, v8

    .end local v0    # "object":Lcom/google/gson/JsonObject;
    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v16    # "object":Lcom/google/gson/JsonObject;
    .restart local v17    # "inputStream":Ljava/io/InputStream;
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;

    .line 115
    .local v0, "matchElement":Lcom/google/gson/JsonElement;
    invoke-virtual {v14}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    move-object/from16 v18, v0

    .end local v0    # "matchElement":Lcom/google/gson/JsonElement;
    .local v18, "matchElement":Lcom/google/gson/JsonElement;
    const-string v0, "mnoname"

    if-eqz v15, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/google/gson/JsonElement;

    .line 116
    .local v15, "elem":Lcom/google/gson/JsonElement;
    invoke-virtual {v15}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v19

    .line 117
    .local v19, "obj":Lcom/google/gson/JsonObject;
    move-object/from16 v20, v8

    invoke-virtual {v15}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v8

    invoke-virtual {v8, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v8

    .line 118
    .local v8, "name":Ljava/lang/String;
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v21

    move-object/from16 v22, v9

    .end local v9    # "parser":Lcom/google/gson/JsonParser;
    .local v22, "parser":Lcom/google/gson/JsonParser;
    const-string v9, " found"

    if-nez v21, :cond_8

    .line 119
    move-object/from16 v21, v10

    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .local v21, "reader":Lcom/google/gson/stream/JsonReader;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v23, v11

    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .local v23, "element":Lcom/google/gson/JsonElement;
    sget-char v11, Lcom/sec/internal/ims/util/Mno;->MVNO_DELIMITER:C

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 120
    .local v10, "fullMnoName":Ljava/lang/String;
    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 122
    move-object/from16 v11, v19

    .line 123
    .end local v18    # "matchElement":Lcom/google/gson/JsonElement;
    .local v11, "matchElement":Lcom/google/gson/JsonElement;
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v24, v10

    .end local v10    # "fullMnoName":Ljava/lang/String;
    .local v24, "fullMnoName":Ljava/lang/String;
    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    move-object/from16 v18, v11

    .end local v11    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v18    # "matchElement":Lcom/google/gson/JsonElement;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v25, v14

    .end local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .local v25, "globalSettingsArray":Lcom/google/gson/JsonArray;
    const-string v14, "loadGlobalSettings - mvnoname on json:"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v10, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 124
    move-object/from16 v4, v18

    goto/16 :goto_5

    .line 125
    .end local v24    # "fullMnoName":Ljava/lang/String;
    .end local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v10    # "fullMnoName":Ljava/lang/String;
    .restart local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    :cond_6
    move-object/from16 v24, v10

    move-object/from16 v25, v14

    .end local v10    # "fullMnoName":Ljava/lang/String;
    .end local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v24    # "fullMnoName":Ljava/lang/String;
    .restart local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    invoke-virtual {v8, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 127
    move-object/from16 v0, v19

    .line 128
    .end local v18    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v0    # "matchElement":Lcom/google/gson/JsonElement;
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "loadGlobalSettings - primary mnoname on json:"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v10, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_3

    .line 125
    .end local v0    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v18    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_7
    move-object/from16 v0, v18

    .line 131
    .end local v18    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v24    # "fullMnoName":Ljava/lang/String;
    .restart local v0    # "matchElement":Lcom/google/gson/JsonElement;
    :goto_3
    goto :goto_4

    .end local v0    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .end local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .local v10, "reader":Lcom/google/gson/stream/JsonReader;
    .local v11, "element":Lcom/google/gson/JsonElement;
    .restart local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v18    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_8
    move-object/from16 v21, v10

    move-object/from16 v23, v11

    move-object/from16 v25, v14

    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .end local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v23    # "element":Lcom/google/gson/JsonElement;
    .restart local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    invoke-virtual {v8, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 133
    move-object/from16 v4, v19

    .line 134
    .end local v18    # "matchElement":Lcom/google/gson/JsonElement;
    .local v4, "matchElement":Lcom/google/gson/JsonElement;
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v11, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v4

    .end local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v18    # "matchElement":Lcom/google/gson/JsonElement;
    const-string v4, "loadGlobalSettings - mnoname on json:"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v11, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 135
    move-object/from16 v4, v18

    goto :goto_5

    .line 131
    :cond_9
    move-object/from16 v0, v18

    .line 137
    .end local v8    # "name":Ljava/lang/String;
    .end local v15    # "elem":Lcom/google/gson/JsonElement;
    .end local v18    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v19    # "obj":Lcom/google/gson/JsonObject;
    .restart local v0    # "matchElement":Lcom/google/gson/JsonElement;
    :goto_4
    move-object/from16 v4, p3

    move-object/from16 v8, v20

    move-object/from16 v10, v21

    move-object/from16 v9, v22

    move-object/from16 v11, v23

    move-object/from16 v14, v25

    goto/16 :goto_2

    .line 115
    .end local v0    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v22    # "parser":Lcom/google/gson/JsonParser;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .end local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v9    # "parser":Lcom/google/gson/JsonParser;
    .restart local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v11    # "element":Lcom/google/gson/JsonElement;
    .restart local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v18    # "matchElement":Lcom/google/gson/JsonElement;
    :cond_a
    move-object/from16 v22, v9

    move-object/from16 v21, v10

    move-object/from16 v23, v11

    move-object/from16 v25, v14

    .end local v9    # "parser":Lcom/google/gson/JsonParser;
    .end local v10    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v11    # "element":Lcom/google/gson/JsonElement;
    .end local v14    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .restart local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .restart local v22    # "parser":Lcom/google/gson/JsonParser;
    .restart local v23    # "element":Lcom/google/gson/JsonElement;
    .restart local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    move-object/from16 v4, v18

    .line 139
    .end local v18    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v4    # "matchElement":Lcom/google/gson/JsonElement;
    :goto_5
    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v8

    if-eqz v8, :cond_b

    .line 141
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const-string v10, "load: No matched setting load default setting"

    invoke-static {v8, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 142
    move-object v4, v13

    goto :goto_6

    .line 144
    :cond_b
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    if-eqz v8, :cond_c

    .line 145
    iget-object v8, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mAutoUpdate:Lcom/sec/internal/ims/settings/ImsAutoUpdate;

    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/settings/ImsAutoUpdate;->getUpdatedGlobalSetting(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v4

    .line 149
    :cond_c
    :goto_6
    invoke-static {v12, v4}, Lcom/sec/internal/ims/config/ImsUtil;->merge(Lcom/google/gson/JsonElement;Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonElement;

    move-result-object v4

    .line 150
    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v8

    .line 153
    .local v8, "matchObject":Lcom/google/gson/JsonObject;
    if-eqz v2, :cond_d

    if-eqz v5, :cond_d

    .line 154
    invoke-virtual {v1, v7, v6, v8}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->overwriteCscImsSettings(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;Lcom/google/gson/JsonObject;)V

    .line 158
    :cond_d
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->save(Lcom/google/gson/JsonObject;)V

    .line 161
    if-eqz v2, :cond_13

    .line 164
    iget-object v11, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    iget v14, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const/4 v15, -0x1

    invoke-static {v11, v15, v14}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v11

    const-string v14, ",INITIAL:"

    const-string v9, "] from global settings as initial"

    if-ne v11, v15, :cond_10

    .line 165
    const-string v11, "mmtel"

    invoke-virtual {v1, v6, v11}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->supportFeatureFromMnoInfo(Landroid/content/ContentValues;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_f

    .line 167
    nop

    .line 166
    const-string/jumbo v11, "volte_domestic_default_enabled"

    invoke-virtual {v8, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v11

    .line 167
    invoke-virtual {v11}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v11

    if-eqz v11, :cond_e

    .line 168
    const/4 v11, 0x0

    goto :goto_7

    :cond_e
    const/4 v11, 0x1

    .line 169
    .local v11, "voiceCallType":I
    :goto_7
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    iget v15, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-static {v10, v11, v15}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 170
    iget-object v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v15, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    move-object/from16 v24, v4

    .end local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .local v24, "matchElement":Lcom/google/gson/JsonElement;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v7

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v26, "mno":Lcom/sec/internal/ims/util/Mno;
    const-string v7, "Set voicecall_type to ["

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v15, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 172
    const v4, 0x10020003

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_8

    .line 165
    .end local v11    # "voiceCallType":I
    .end local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_f
    move-object/from16 v24, v4

    move-object/from16 v26, v7

    .end local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_8

    .line 164
    .end local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_10
    move-object/from16 v24, v4

    move-object/from16 v26, v7

    .line 175
    .end local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_8
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const/4 v10, -0x1

    invoke-static {v4, v10, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVideoCallType(Landroid/content/Context;II)I

    move-result v4

    if-ne v4, v10, :cond_12

    .line 176
    const-string v4, "mmtel-video"

    invoke-virtual {v1, v6, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->supportFeatureFromMnoInfo(Landroid/content/ContentValues;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 177
    const-string/jumbo v4, "vt_default_enabled"

    invoke-virtual {v8, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v4

    if-eqz v4, :cond_11

    .line 178
    const/4 v4, 0x0

    goto :goto_9

    :cond_11
    const/4 v4, 0x1

    .line 179
    .local v4, "videoCallType":I
    :goto_9
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-static {v7, v4, v10}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVideoCallType(Landroid/content/Context;II)V

    .line 180
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Set videocall_type to ["

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 182
    const v7, 0x10020004

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget v11, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 185
    .end local v4    # "videoCallType":I
    :cond_12
    iget-object v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    iget v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const/4 v10, -0x1

    invoke-static {v4, v10, v7}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v4

    if-ne v4, v10, :cond_14

    .line 186
    const-string/jumbo v4, "rcs_default_enabled"

    invoke-virtual {v8, v4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v4

    .line 187
    .local v4, "rcsUserSetting":I
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-static {v7, v4, v10}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setRcsUserSetting(Landroid/content/Context;II)V

    .line 188
    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Set rcs_user_switch to ["

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v10, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 190
    const v7, 0x10020006

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ",SET INITIAL RCS SETTING:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_a

    .line 161
    .end local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v4, "matchElement":Lcom/google/gson/JsonElement;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_13
    move-object/from16 v24, v4

    move-object/from16 v26, v7

    .line 194
    .end local v4    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_14
    :goto_a
    iget v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    iget-object v7, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    const-string v9, "globalsettings"

    const/4 v10, 0x0

    invoke-static {v4, v7, v9, v10, v10}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 196
    .local v4, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    .line 197
    .local v7, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v9, "loaded"

    const/4 v10, 0x1

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 198
    iget v9, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-static {v9}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "nwcode"

    invoke-interface {v7, v10, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 199
    invoke-interface {v7, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 200
    const-string v0, "cscimssettingtype"

    invoke-interface {v7, v0, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 201
    const-string v0, "hassim"

    invoke-interface {v7, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 203
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v9, "gcfmode"

    invoke-interface {v7, v9, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 204
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->saveBuildInfo()Ljava/lang/String;

    move-result-object v0

    const-string v9, "buildinfo"

    invoke-interface {v7, v9, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 205
    const-string v0, "imsi"

    invoke-virtual {v6, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 206
    .local v9, "imsi":Ljava/lang/String;
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_15

    .line 207
    invoke-interface {v7, v0, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 209
    :cond_15
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 211
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v10, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    .line 212
    invoke-virtual {v10}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v10

    iget v11, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    invoke-static {v10, v11}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v10

    const/4 v11, 0x0

    .line 211
    invoke-virtual {v0, v10, v11}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 213
    return-void

    .line 85
    .end local v4    # "sp":Landroid/content/SharedPreferences;
    .end local v9    # "imsi":Ljava/lang/String;
    .end local v12    # "defaultElement":Lcom/google/gson/JsonElement;
    .end local v13    # "nohitElement":Lcom/google/gson/JsonElement;
    .end local v16    # "object":Lcom/google/gson/JsonObject;
    .end local v17    # "inputStream":Ljava/io/InputStream;
    .end local v21    # "reader":Lcom/google/gson/stream/JsonReader;
    .end local v22    # "parser":Lcom/google/gson/JsonParser;
    .end local v23    # "element":Lcom/google/gson/JsonElement;
    .end local v24    # "matchElement":Lcom/google/gson/JsonElement;
    .end local v25    # "globalSettingsArray":Lcom/google/gson/JsonArray;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    .local v8, "inputStream":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v26, v7

    move-object/from16 v17, v8

    move-object v4, v0

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "inputStream":Ljava/io/InputStream;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_d

    .line 81
    .end local v17    # "inputStream":Ljava/io/InputStream;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v8    # "inputStream":Ljava/io/InputStream;
    :catch_1
    move-exception v0

    move-object/from16 v26, v7

    move-object/from16 v17, v8

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "inputStream":Ljava/io/InputStream;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_b

    .line 85
    .end local v17    # "inputStream":Ljava/io/InputStream;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v8    # "inputStream":Ljava/io/InputStream;
    :catchall_1
    move-exception v0

    move-object/from16 v26, v7

    move-object v4, v0

    move-object/from16 v17, v8

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    goto :goto_d

    .line 81
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    :catch_2
    move-exception v0

    move-object/from16 v26, v7

    .end local v7    # "mno":Lcom/sec/internal/ims/util/Mno;
    .restart local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    :goto_b
    move-object v4, v0

    .line 82
    .local v4, "e":Ljava/io/IOException;
    :try_start_3
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 85
    if-eqz v8, :cond_16

    .line 87
    :try_start_4
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 90
    goto :goto_c

    .line 88
    :catch_3
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 89
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 83
    .end local v0    # "e1":Ljava/io/IOException;
    :cond_16
    :goto_c
    return-void

    .line 85
    .end local v4    # "e":Ljava/io/IOException;
    :catchall_2
    move-exception v0

    move-object v4, v0

    move-object/from16 v17, v8

    .end local v8    # "inputStream":Ljava/io/InputStream;
    .restart local v17    # "inputStream":Ljava/io/InputStream;
    :goto_d
    if-eqz v17, :cond_17

    .line 87
    :try_start_5
    invoke-virtual/range {v17 .. v17}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 90
    goto :goto_e

    .line 88
    :catch_4
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 89
    .restart local v0    # "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 90
    .end local v0    # "e1":Ljava/io/IOException;
    :cond_17
    :goto_e
    throw v4

    .line 58
    .end local v17    # "inputStream":Ljava/io/InputStream;
    .end local v26    # "mno":Lcom/sec/internal/ims/util/Mno;
    :cond_18
    :goto_f
    iget-object v0, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->LOG_TAG:Ljava/lang/String;

    iget v4, v1, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepoEur;->mPhoneId:I

    const-string v7, "load: globalSettings is not identified."

    invoke-static {v0, v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 59
    return-void
.end method
