.class public Lcom/sec/internal/ims/util/picturetool/JpgContext;
.super Lcom/sec/internal/ims/util/picturetool/SupportedContextAdapter;
.source "JpgContext.java"


# static fields
.field protected static final EXT_JPG:Ljava/lang/String; = "image/jpeg"

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mExifProcessor:Lcom/sec/internal/ims/util/picturetool/ExifProcessor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/sec/internal/ims/util/picturetool/JpgContext;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/picturetool/JpgContext;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/util/picturetool/ExifProcessor;)V
    .locals 0
    .param p1, "exifProcessor"    # Lcom/sec/internal/ims/util/picturetool/ExifProcessor;

    .line 24
    invoke-direct {p0}, Lcom/sec/internal/ims/util/picturetool/SupportedContextAdapter;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/sec/internal/ims/util/picturetool/JpgContext;->mExifProcessor:Lcom/sec/internal/ims/util/picturetool/ExifProcessor;

    .line 27
    return-void
.end method


# virtual methods
.method public getDestinationFormat()Landroid/graphics/Bitmap$CompressFormat;
    .locals 1

    .line 32
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    return-object v0
.end method

.method public getMime()Ljava/lang/String;
    .locals 1

    .line 37
    const-string v0, "image/jpeg"

    return-object v0
.end method

.method public processSpecificData(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationFile"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    sget-object v0, Lcom/sec/internal/ims/util/picturetool/JpgContext;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "processSpecificData: Enter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/JpgContext;->mExifProcessor:Lcom/sec/internal/ims/util/picturetool/ExifProcessor;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/util/picturetool/ExifProcessor;->process(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    goto :goto_0

    .line 57
    :catch_0
    move-exception v0

    .line 58
    .local v0, "e":Ljava/io/IOException;
    sget-object v1, Lcom/sec/internal/ims/util/picturetool/JpgContext;->LOG_TAG:Ljava/lang/String;

    const-string v2, "IOException from ExifProcessor but use destinationFile"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .end local v0    # "e":Ljava/io/IOException;
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/util/picturetool/JpgContext;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "processSpecificData: Exit"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 43
    const-class v0, Lcom/sec/internal/ims/util/picturetool/JpgContext;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
