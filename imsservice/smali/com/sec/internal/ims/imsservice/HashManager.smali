.class public Lcom/sec/internal/ims/imsservice/HashManager;
.super Ljava/lang/Object;
.source "HashManager.java"


# static fields
.field private static final ALGORITHM_MD5:Ljava/lang/String; = "MD5"

.field public static final HASH_IMSUPDATE:Ljava/lang/String; = "imsupdate"

.field private static final POSTFIX_FOR_MEMO:Ljava/lang/String; = "_memo"

.field private static volatile mInstance:Lcom/sec/internal/ims/imsservice/HashManager;


# instance fields
.field private mSharedPrefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/HashManager;->mInstance:Lcom/sec/internal/ims/imsservice/HashManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/HashManager;->mSharedPrefs:Landroid/content/SharedPreferences;

    .line 34
    const/4 v0, 0x0

    const/4 v1, -0x1

    const-string v2, "imsconfig"

    invoke-static {v1, p1, v2, v0, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/HashManager;->mSharedPrefs:Landroid/content/SharedPreferences;

    .line 36
    return-void
.end method

.method private calcMD5([B)[B
    .locals 2
    .param p1, "a1"    # [B

    .line 75
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 76
    .local v0, "digest":Ljava/security/MessageDigest;
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 77
    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update([B)V

    .line 78
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 79
    .end local v0    # "digest":Ljava/security/MessageDigest;
    :catch_0
    move-exception v0

    .line 80
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    invoke-virtual {v0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    .line 82
    .end local v0    # "e":Ljava/security/NoSuchAlgorithmException;
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/imsservice/HashManager;
    .locals 2
    .param p0, "ctx"    # Landroid/content/Context;

    .line 39
    sget-object v0, Lcom/sec/internal/ims/imsservice/HashManager;->mInstance:Lcom/sec/internal/ims/imsservice/HashManager;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Lcom/sec/internal/ims/imsservice/HashManager;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/HashManager;->mInstance:Lcom/sec/internal/ims/imsservice/HashManager;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Lcom/sec/internal/ims/imsservice/HashManager;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/HashManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/HashManager;->mInstance:Lcom/sec/internal/ims/imsservice/HashManager;

    .line 44
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 46
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/HashManager;->mInstance:Lcom/sec/internal/ims/imsservice/HashManager;

    return-object v0
.end method

.method private getOldHash(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/HashManager;->mSharedPrefs:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getHash(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "content"    # [B

    .line 50
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/HashManager;->calcMD5([B)[B

    move-result-object v1

    invoke-static {v1}, Lorg/apache/commons/codec/binary/Hex;->encodeHex([B)[C

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public isHashChanged(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "hash"    # Ljava/lang/String;

    .line 54
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/HashManager;->getOldHash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public saveHash(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "hash"    # Ljava/lang/String;

    .line 62
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/HashManager;->mSharedPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 63
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 64
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 65
    return-void
.end method

.method public saveMemo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "memo"    # Ljava/lang/String;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/HashManager;->mSharedPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 69
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_memo"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 70
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    return-void
.end method
