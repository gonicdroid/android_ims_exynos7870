.class public Lcom/sec/internal/ims/util/ThumbnailTool;
.super Landroid/os/Handler;
.source "ThumbnailTool.java"

# interfaces
.implements Lcom/sec/internal/ims/util/IThumbnailTool;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    }
.end annotation


# static fields
.field private static final EVT_THUMBNAIL_CREATE:I = 0x3e8

.field private static final EVT_THUMBNAIL_CREATE_FROM_IMAGE:I = 0x3e9

.field private static final EVT_THUMBNAIL_CREATE_FROM_IMAGE_AS_SIZE:I = 0x3ea

.field private static final EVT_THUMBNAIL_CREATE_FROM_VIDEO:I = 0x3eb

.field private static final EVT_THUMBNAIL_CREATE_FROM_VIDEO_AS_SIZE:I = 0x3ec

.field private static final EXT_PNG:Ljava/lang/String; = "image/png"

.field private static final IMAGE_EXTENSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOG_TAG:Ljava/lang/String; = "ThumbnailTool"

.field private static final SUBDIR_NAME:Ljava/lang/String; = ".rcs_thumbnail"

.field private static final VIDEO_EXTENSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mBitmapExtractor:Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;

.field private mComplexImageExtractor:Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;

.field private mContentTypeContextCreator:Lcom/sec/internal/ims/util/picturetool/ContentTypeContextCreator;

.field private mContext:Landroid/content/Context;

.field private mImageDimensionsExtractor:Lcom/sec/internal/ims/util/picturetool/ImageDimensionsExtractor;

.field private mPanicDescriptor:Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;

.field private mSavedDir:Ljava/lang/String;

.field private mVideoPreviewExtractor:Lcom/sec/internal/ims/util/picturetool/VideoPreviewExtractor;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 60
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "JPG"

    const-string v2, "JPEG"

    const-string v3, "BMP"

    const-string v4, "PNG"

    const-string v5, "GIF"

    const-string v6, "WBMP"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 61
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/sec/internal/ims/util/ThumbnailTool;->IMAGE_EXTENSIONS:Ljava/util/Set;

    .line 63
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "3GP"

    const-string v2, "MP4"

    const-string v3, "AVI"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 64
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/sec/internal/ims/util/ThumbnailTool;->VIDEO_EXTENSIONS:Ljava/util/Set;

    .line 63
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 86
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 58
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mSavedDir:Ljava/lang/String;

    .line 87
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mComplexImageExtractor:Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;

    .line 88
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/ImageDimensionsExtractor;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/picturetool/ImageDimensionsExtractor;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mImageDimensionsExtractor:Lcom/sec/internal/ims/util/picturetool/ImageDimensionsExtractor;

    .line 89
    iput-object p1, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mContext:Landroid/content/Context;

    .line 90
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/PanicCompressionDescriptor;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/picturetool/PanicCompressionDescriptor;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mPanicDescriptor:Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;

    .line 91
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mBitmapExtractor:Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;

    .line 92
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/ContentTypeContextCreator;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/picturetool/ContentTypeContextCreator;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mContentTypeContextCreator:Lcom/sec/internal/ims/util/picturetool/ContentTypeContextCreator;

    .line 93
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/VideoPreviewExtractor;

    iget-object v1, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mBitmapExtractor:Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/picturetool/VideoPreviewExtractor;-><init>(Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;)V

    iput-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mVideoPreviewExtractor:Lcom/sec/internal/ims/util/picturetool/VideoPreviewExtractor;

    .line 94
    return-void
.end method

.method private closeStream(Ljava/io/Closeable;Ljava/lang/String;)V
    .locals 4
    .param p1, "cloaseable"    # Ljava/io/Closeable;
    .param p2, "type"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 501
    if-eqz p1, :cond_0

    .line 503
    :try_start_0
    invoke-interface {p1}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 506
    goto :goto_0

    .line 504
    :catch_0
    move-exception v0

    .line 505
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t close stream: e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 508
    .end local v0    # "e":Ljava/io/IOException;
    :cond_0
    :goto_0
    return-void
.end method

.method private createThumbFromImage(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;
    .locals 27
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;
    .param p3, "maxSize"    # J
    .param p5, "maxWidth"    # I
    .param p6, "maxHeight"    # I

    .line 255
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-wide/from16 v14, p3

    move/from16 v9, p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createThumbFromImage: [originalFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", destinationDirectory="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v13, "ThumbnailTool"

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    const/4 v1, 0x0

    .line 265
    .local v1, "complexImage":Ljava/io/File;
    :try_start_0
    iget-object v0, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mComplexImageExtractor:Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;->extractFrom(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    move-object v1, v0

    .line 266
    iget-object v0, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mComplexImageExtractor:Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/picturetool/ComplexImageExtractor;->release()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    move-object v0, v1

    goto :goto_0

    .line 267
    :catch_0
    move-exception v0

    .line 268
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v2, "could not extract complex image"

    invoke-static {v13, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 271
    .end local v1    # "complexImage":Ljava/io/File;
    .local v0, "complexImage":Ljava/io/File;
    :goto_0
    const/16 v16, 0x0

    if-nez v0, :cond_0

    .line 272
    const-string v1, "complexImage == null"

    invoke-static {v13, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    return-object v16

    .line 275
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 276
    .local v7, "imageSize":J
    invoke-direct {v10, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->getImageDimensions(Ljava/io/File;)Landroid/util/Pair;

    move-result-object v5

    .line 277
    .local v5, "imageDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    if-nez v5, :cond_1

    .line 278
    const-string v1, "imageDimensions == null"

    invoke-static {v13, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    return-object v16

    .line 282
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createThumbFromImage: imageSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", maxSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", dimension="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", maxWidth="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    cmp-long v1, v7, v14

    if-gtz v1, :cond_2

    iget-object v1, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gt v1, v9, :cond_2

    iget-object v1, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 286
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v6, p6

    if-gt v1, v6, :cond_3

    .line 287
    invoke-virtual {v10, v0, v12}, Lcom/sec/internal/ims/util/ThumbnailTool;->createCopyPaste(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 285
    :cond_2
    move/from16 v6, p6

    .line 290
    :cond_3
    iget-object v1, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 291
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v1, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 290
    move-wide v1, v7

    move-object v11, v5

    .end local v5    # "imageDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v11, "imageDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move-wide/from16 v5, p3

    move-wide/from16 v23, v7

    .end local v7    # "imageSize":J
    .local v23, "imageSize":J
    move/from16 v7, p5

    move/from16 v8, p6

    invoke-static/range {v1 .. v8}, Lcom/sec/internal/ims/util/picturetool/ReadScaleCalculator;->calculate(JIIJII)I

    move-result v25

    .line 293
    .local v25, "readScale":I
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v1}, Lcom/sec/internal/ims/util/ThumbnailTool;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 294
    .local v26, "ext":Ljava/lang/String;
    if-nez v26, :cond_4

    .line 295
    const-string v1, "ext == null"

    invoke-static {v13, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    return-object v16

    .line 298
    :cond_4
    invoke-static/range {v26 .. v26}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 301
    .local v7, "contentType":Ljava/lang/String;
    const-string v1, "image/png"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    cmp-long v1, v23, v14

    if-gtz v1, :cond_5

    .line 302
    new-instance v8, Lcom/sec/internal/ims/util/picturetool/PngLazyCompressionDescriptor;

    iget-object v1, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 303
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v1, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v6, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mPanicDescriptor:Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;

    move-object v1, v8

    move/from16 v4, p5

    move/from16 v5, p6

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/util/picturetool/PngLazyCompressionDescriptor;-><init>(IIIILcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)V

    move-object v13, v1

    .local v1, "descriptor":Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;
    goto :goto_1

    .line 306
    .end local v1    # "descriptor":Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;
    :cond_5
    new-instance v1, Lcom/sec/internal/ims/util/picturetool/FullCompressionDescriptor;

    iget-object v2, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    .line 307
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v16

    iget-object v2, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v17

    iget-object v2, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mPanicDescriptor:Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;

    move-object v13, v1

    move-wide/from16 v14, v23

    move-wide/from16 v18, p3

    move/from16 v20, p5

    move/from16 v21, p6

    move-object/from16 v22, v2

    invoke-direct/range {v13 .. v22}, Lcom/sec/internal/ims/util/picturetool/FullCompressionDescriptor;-><init>(JIIJIILcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)V

    .line 310
    .local v13, "descriptor":Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;
    :goto_1
    move-object/from16 v1, p0

    move-object v2, v0

    move-object/from16 v3, p2

    move/from16 v4, v25

    move-wide/from16 v5, v23

    move-object v14, v7

    .end local v7    # "contentType":Ljava/lang/String;
    .local v14, "contentType":Ljava/lang/String;
    move-wide/from16 v7, p3

    move-object v9, v13

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromStillPicture(Ljava/io/File;Ljava/io/File;IJJLcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private createThumbFromMotionPicture(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;
    .locals 29
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;
    .param p3, "maxSize"    # J
    .param p5, "maxWidth"    # I
    .param p6, "maxHeight"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
        }
    .end annotation

    .line 527
    move-object/from16 v10, p0

    const-string/jumbo v11, "tmpFile.delete() error"

    const/4 v0, 0x0

    .line 528
    .local v0, "file":Ljava/io/File;
    iget-object v1, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 529
    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    move-object v12, v0

    goto :goto_0

    .line 528
    :cond_0
    move-object v12, v0

    .line 531
    .end local v0    # "file":Ljava/io/File;
    .local v12, "file":Ljava/io/File;
    :goto_0
    const-string v13, "ThumbnailTool"

    if-nez v12, :cond_1

    .line 532
    const-string v0, "file == null"

    invoke-static {v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    const/4 v0, 0x0

    return-object v0

    .line 535
    :cond_1
    iget-object v0, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mVideoPreviewExtractor:Lcom/sec/internal/ims/util/picturetool/VideoPreviewExtractor;

    move-object/from16 v14, p1

    invoke-virtual {v0, v14, v12}, Lcom/sec/internal/ims/util/picturetool/VideoPreviewExtractor;->extract(Ljava/io/File;Ljava/io/File;)Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;

    move-result-object v15

    .line 537
    .local v15, "videoPreview":Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;
    invoke-interface {v15}, Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;->getFile()Ljava/io/File;

    move-result-object v8

    .line 538
    .local v8, "tmpFile":Ljava/io/File;
    iget-object v0, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mBitmapExtractor:Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;

    const/4 v1, 0x1

    .line 539
    invoke-virtual {v0, v8, v1}, Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;->extractFromImage(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v16

    .line 540
    .local v16, "originalThumbnail":Landroid/graphics/Bitmap;
    invoke-interface {v15}, Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;->getDimensions()Landroid/util/Pair;

    move-result-object v6

    .line 542
    .local v6, "imageDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    invoke-interface {v15}, Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;->getSize()J

    move-result-wide v27

    .line 545
    .local v27, "imageSize":J
    new-instance v0, Lcom/sec/internal/ims/util/picturetool/FullCompressionDescriptor;

    iget-object v1, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 546
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v20

    iget-object v1, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v21

    iget-object v1, v10, Lcom/sec/internal/ims/util/ThumbnailTool;->mPanicDescriptor:Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;

    move-object/from16 v17, v0

    move-wide/from16 v18, v27

    move-wide/from16 v22, p3

    move/from16 v24, p5

    move/from16 v25, p6

    move-object/from16 v26, v1

    invoke-direct/range {v17 .. v26}, Lcom/sec/internal/ims/util/picturetool/FullCompressionDescriptor;-><init>(JIIJIILcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)V

    move-object v9, v0

    .line 550
    .local v9, "descriptor":Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;
    move-object/from16 v1, p0

    move-object v2, v8

    move-object/from16 v3, p2

    move-wide/from16 v4, v27

    move-object/from16 v17, v6

    .end local v6    # "imageDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v17, "imageDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move-wide/from16 v6, p3

    move-object/from16 v18, v8

    .end local v8    # "tmpFile":Ljava/io/File;
    .local v18, "tmpFile":Ljava/io/File;
    move-object/from16 v8, v16

    :try_start_0
    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromMotionPicture(Ljava/io/File;Ljava/io/File;JJLandroid/graphics/Bitmap;Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 553
    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->recycle()V

    .line 554
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    move-result v1

    .line 555
    .local v1, "isDelete":Z
    if-nez v1, :cond_2

    .line 556
    invoke-static {v13, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    .end local v1    # "isDelete":Z
    :cond_2
    return-object v0

    .line 553
    :catchall_0
    move-exception v0

    move-object v1, v0

    invoke-virtual/range {v16 .. v16}, Landroid/graphics/Bitmap;->recycle()V

    .line 554
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->delete()Z

    move-result v0

    .line 555
    .local v0, "isDelete":Z
    if-nez v0, :cond_3

    .line 556
    invoke-static {v13, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 558
    .end local v0    # "isDelete":Z
    :cond_3
    throw v1
.end method

.method private createThumbFromMotionPicture(Ljava/io/File;Ljava/io/File;JJLandroid/graphics/Bitmap;Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;
    .locals 16
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;
    .param p3, "imageSize"    # J
    .param p5, "maxSize"    # J
    .param p7, "originalImage"    # Landroid/graphics/Bitmap;
    .param p8, "descriptor"    # Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
        }
    .end annotation

    .line 566
    move-object/from16 v9, p0

    move-wide/from16 v10, p3

    move-wide/from16 v12, p5

    invoke-direct {v9, v10, v11, v12, v13}, Lcom/sec/internal/ims/util/ThumbnailTool;->getReadScale(JJ)I

    move-result v14

    .line 568
    .local v14, "readScale":I
    nop

    .line 569
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v15, p7

    invoke-static {v15, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    .line 568
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromPicture(Ljava/io/File;Ljava/io/File;JJLandroid/util/Pair;Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private createThumbFromPicture(Ljava/io/File;Ljava/io/File;JJLandroid/util/Pair;Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;
    .locals 24
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;
    .param p3, "imageSize"    # J
    .param p5, "maxSize"    # J
    .param p8, "descriptor"    # Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "JJ",
            "Landroid/util/Pair<",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
        }
    .end annotation

    .line 367
    .local p7, "originalImage":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/graphics/Bitmap;Ljava/lang/Integer;>;"
    move-object/from16 v6, p0

    move-object/from16 v7, p7

    iget-object v0, v6, Lcom/sec/internal/ims/util/ThumbnailTool;->mContext:Landroid/content/Context;

    const/4 v8, 0x0

    const-string v9, "ThumbnailTool"

    if-eqz v0, :cond_b

    if-nez v7, :cond_0

    move-object/from16 v0, p1

    move-object/from16 v12, p2

    move-object/from16 v15, p8

    goto/16 :goto_4

    .line 372
    :cond_0
    iget-object v0, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v0, :cond_1

    .line 373
    const-string/jumbo v0, "originalImage.first == null"

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    return-object v8

    .line 377
    :cond_1
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/util/ThumbnailTool;->getContentTypeContext(Ljava/io/File;)Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;

    move-result-object v10

    .line 379
    .local v10, "mContentTypeContext":Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;
    if-nez v10, :cond_2

    .line 380
    const-string v0, "mContentTypeContext == null"

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    return-object v8

    .line 383
    :cond_2
    invoke-interface {v10}, Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;->validateExtension()V

    .line 385
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    .line 386
    .local v11, "fileName":Ljava/lang/String;
    move-object/from16 v12, p2

    invoke-interface {v10, v12, v11}, Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;->getFinalFilePath(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v13

    .line 388
    .local v13, "outputFile":Ljava/io/File;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createThumbFromPicture: outputFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    move-wide/from16 v0, p3

    .line 391
    .local v0, "currentImageSize":J
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v2

    move-wide v4, v0

    .line 393
    .end local v0    # "currentImageSize":J
    .local v4, "currentImageSize":J
    .local v14, "tmpFiles":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    :goto_0
    nop

    .line 394
    move-object/from16 v15, p8

    invoke-interface {v15, v4, v5}, Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;->next(J)Landroid/util/Pair;

    move-result-object v3

    .line 395
    .local v3, "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v0, v6, Lcom/sec/internal/ims/util/ThumbnailTool;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    .line 396
    .local v2, "file":Ljava/io/File;
    if-nez v2, :cond_3

    .line 397
    const-string v0, "file == null"

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    return-object v8

    .line 400
    :cond_3
    invoke-static {v11, v2}, Lcom/sec/internal/ims/util/picturetool/UniqueFilePathResolver;->getUniqueFile(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 401
    .local v1, "tmpFile":Ljava/io/File;
    const/4 v0, 0x0

    invoke-interface {v14, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 403
    const/4 v0, 0x1

    if-eqz v3, :cond_6

    .line 404
    iget-object v8, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 405
    .local v8, "scale":I
    if-ne v8, v0, :cond_4

    .line 406
    iget-object v0, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    move-object/from16 v18, v2

    .end local v2    # "file":Ljava/io/File;
    .local v18, "file":Ljava/io/File;
    iget-object v2, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    .line 407
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 408
    move-wide/from16 v19, v4

    .end local v4    # "currentImageSize":J
    .local v19, "currentImageSize":J
    invoke-interface {v10}, Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;->getDestinationFormat()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v4

    .line 406
    invoke-direct {v6, v0, v1, v2, v4}, Lcom/sec/internal/ims/util/ThumbnailTool;->saveBitmapToFile(Landroid/graphics/Bitmap;Ljava/io/File;ILandroid/graphics/Bitmap$CompressFormat;)V

    move-object/from16 v17, v1

    move-object/from16 v22, v3

    const/4 v6, 0x1

    goto :goto_1

    .line 410
    .end local v18    # "file":Ljava/io/File;
    .end local v19    # "currentImageSize":J
    .restart local v2    # "file":Ljava/io/File;
    .restart local v4    # "currentImageSize":J
    :cond_4
    move-object/from16 v18, v2

    move-wide/from16 v19, v4

    .end local v2    # "file":Ljava/io/File;
    .end local v4    # "currentImageSize":J
    .restart local v18    # "file":Ljava/io/File;
    .restart local v19    # "currentImageSize":J
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/util/ThumbnailTool;->getImageDimensions(Ljava/io/File;)Landroid/util/Pair;

    move-result-object v5

    .line 412
    .local v5, "originalDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    if-nez v5, :cond_5

    .line 413
    const-string/jumbo v0, "originalDimensions == null"

    invoke-static {v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    const/4 v0, 0x0

    return-object v0

    .line 416
    :cond_5
    iget-object v0, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Landroid/graphics/Bitmap;

    iget-object v0, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    .line 417
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 418
    invoke-interface {v10}, Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;->getDestinationFormat()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v21

    iget-object v0, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    .line 419
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    div-int/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v22, v1

    .end local v1    # "tmpFile":Ljava/io/File;
    .local v22, "tmpFile":Ljava/io/File;
    iget-object v1, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 420
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    div-int/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 419
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v23

    .line 416
    const/4 v1, 0x1

    move-object/from16 v0, p0

    move v6, v1

    move-object/from16 v17, v22

    .end local v22    # "tmpFile":Ljava/io/File;
    .local v17, "tmpFile":Ljava/io/File;
    move-object v1, v2

    move-object/from16 v2, v17

    move-object/from16 v22, v3

    .end local v3    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v22, "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move v3, v4

    move-object/from16 v4, v21

    move-object/from16 v21, v5

    .end local v5    # "originalDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .local v21, "originalDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    move-object/from16 v5, v23

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/util/ThumbnailTool;->saveBitmapToFile(Landroid/graphics/Bitmap;Ljava/io/File;ILandroid/graphics/Bitmap$CompressFormat;Landroid/util/Pair;)V

    goto :goto_1

    .line 403
    .end local v8    # "scale":I
    .end local v17    # "tmpFile":Ljava/io/File;
    .end local v18    # "file":Ljava/io/File;
    .end local v19    # "currentImageSize":J
    .end local v21    # "originalDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v22    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v1    # "tmpFile":Ljava/io/File;
    .restart local v2    # "file":Ljava/io/File;
    .restart local v3    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v4    # "currentImageSize":J
    :cond_6
    move v6, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v22, v3

    move-wide/from16 v19, v4

    .line 423
    .end local v1    # "tmpFile":Ljava/io/File;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .end local v4    # "currentImageSize":J
    .restart local v17    # "tmpFile":Ljava/io/File;
    .restart local v18    # "file":Ljava/io/File;
    .restart local v19    # "currentImageSize":J
    .restart local v22    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :goto_1
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 425
    .end local v19    # "currentImageSize":J
    .restart local v4    # "currentImageSize":J
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createThumbFromPicture: tmpFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    .end local v17    # "tmpFile":Ljava/io/File;
    .restart local v1    # "tmpFile":Ljava/io/File;
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", size="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    cmp-long v0, v4, p5

    if-gtz v0, :cond_a

    .line 430
    const-wide/16 v16, 0x1400

    cmp-long v0, v4, v16

    if-gtz v0, :cond_7

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v6, :cond_7

    .line 431
    invoke-interface {v14, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 432
    .local v0, "prevFile":Ljava/io/File;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "createThumbFromPicture: use previous tmpFile= "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    move-wide/from16 v19, v4

    .end local v4    # "currentImageSize":J
    .restart local v19    # "currentImageSize":J
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 432
    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    invoke-static {v0, v13}, Lcom/sec/internal/ims/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 435
    .end local v0    # "prevFile":Ljava/io/File;
    goto :goto_2

    .line 430
    .end local v19    # "currentImageSize":J
    .restart local v4    # "currentImageSize":J
    :cond_7
    move-wide/from16 v19, v4

    .line 436
    .end local v4    # "currentImageSize":J
    .restart local v19    # "currentImageSize":J
    invoke-static {v1, v13}, Lcom/sec/internal/ims/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 438
    :goto_2
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 439
    .local v2, "tmpFileToDelete":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    .line 440
    .local v3, "isDelete":Z
    if-nez v3, :cond_8

    .line 441
    const-string/jumbo v4, "tmpFileToDelete.delete() error"

    invoke-static {v9, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    .end local v2    # "tmpFileToDelete":Ljava/io/File;
    .end local v3    # "isDelete":Z
    :cond_8
    goto :goto_3

    .line 445
    :cond_9
    nop

    .line 452
    .end local v1    # "tmpFile":Ljava/io/File;
    .end local v18    # "file":Ljava/io/File;
    .end local v22    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    iget-object v0, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 453
    move-object/from16 v0, p1

    invoke-interface {v10, v0, v13}, Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;->processSpecificData(Ljava/io/File;Ljava/io/File;)V

    .line 455
    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 428
    .end local v19    # "currentImageSize":J
    .restart local v1    # "tmpFile":Ljava/io/File;
    .restart local v4    # "currentImageSize":J
    .restart local v18    # "file":Ljava/io/File;
    .restart local v22    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    :cond_a
    move-object/from16 v0, p1

    move-wide/from16 v19, v4

    .line 447
    .end local v1    # "tmpFile":Ljava/io/File;
    .end local v4    # "currentImageSize":J
    .end local v18    # "file":Ljava/io/File;
    .end local v22    # "compressionParams":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    .restart local v19    # "currentImageSize":J
    const/4 v8, 0x0

    move-object/from16 v6, p0

    goto/16 :goto_0

    .line 367
    .end local v10    # "mContentTypeContext":Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;
    .end local v11    # "fileName":Ljava/lang/String;
    .end local v13    # "outputFile":Ljava/io/File;
    .end local v14    # "tmpFiles":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    .end local v19    # "currentImageSize":J
    :cond_b
    move-object/from16 v0, p1

    move-object/from16 v12, p2

    move-object/from16 v15, p8

    .line 368
    :goto_4
    const-string v1, "mContext == null && originalImage == null"

    invoke-static {v9, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    const/4 v1, 0x0

    return-object v1
.end method

.method private createThumbFromStillPicture(Ljava/io/File;Ljava/io/File;IJJLcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;
    .locals 15
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;
    .param p3, "readScale"    # I
    .param p4, "imageSize"    # J
    .param p6, "maxSize"    # J
    .param p8, "descriptor"    # Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;

    .line 324
    const/4 v1, 0x0

    .line 326
    .local v1, "originalImage":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    move-object v12, p0

    move-object/from16 v13, p1

    move/from16 v14, p3

    :try_start_0
    invoke-direct {p0, v13, v14}, Lcom/sec/internal/ims/util/ThumbnailTool;->extractBitmapFromImage(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v1, v0

    .line 331
    nop

    .line 334
    nop

    .line 335
    :try_start_1
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v10

    .line 334
    move-object v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    move-object/from16 v11, p8

    invoke-direct/range {v3 .. v11}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromPicture(Ljava/io/File;Ljava/io/File;JJLandroid/util/Pair;Lcom/sec/internal/ims/util/picturetool/ICompressionDescriptor;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 339
    :catch_0
    move-exception v0

    .line 340
    .local v0, "e":Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;->printStackTrace()V

    goto :goto_0

    .line 337
    .end local v0    # "e":Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
    :catch_1
    move-exception v0

    .line 338
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 341
    .end local v0    # "e":Ljava/io/IOException;
    nop

    .line 342
    :goto_0
    return-object v2

    .line 328
    :catch_2
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 329
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 330
    return-object v2
.end method

.method private createThumbFromVideo(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;
    .locals 1
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;
    .param p3, "maxSize"    # J
    .param p5, "maxWidth"    # I
    .param p6, "maxHeight"    # I

    .line 514
    :try_start_0
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromMotionPicture(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 518
    :catch_0
    move-exception v0

    .line 519
    .local v0, "e":Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;->printStackTrace()V

    goto :goto_0

    .line 516
    .end local v0    # "e":Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
    :catch_1
    move-exception v0

    .line 517
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 520
    .end local v0    # "e":Ljava/io/IOException;
    nop

    .line 521
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private extractBitmapFromImage(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .locals 1
    .param p1, "image"    # Ljava/io/File;
    .param p2, "scale"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mBitmapExtractor:Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/util/picturetool/BitmapExtractor;->extractFromImage(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private getContentTypeContext(Ljava/io/File;)Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;
    .locals 5
    .param p1, "imageFile"    # Ljava/io/File;

    .line 351
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 352
    .local v0, "ext":Ljava/lang/String;
    const-string v1, "ThumbnailTool"

    if-nez v0, :cond_0

    .line 353
    const-string v2, "ext == null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    const/4 v1, 0x0

    return-object v1

    .line 356
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 357
    .local v2, "mime":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getStillContentTypeContext: mime="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iget-object v1, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mContentTypeContextCreator:Lcom/sec/internal/ims/util/picturetool/ContentTypeContextCreator;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/picturetool/ContentTypeContextCreator;->getContextByMime(Ljava/lang/String;)Lcom/sec/internal/ims/util/picturetool/IContentTypeContext;

    move-result-object v1

    return-object v1
.end method

.method private getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "thumbnailFile"    # Ljava/lang/String;

    .line 76
    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 78
    .local v0, "extOffset":I
    if-gez v0, :cond_0

    .line 79
    const/4 v1, 0x0

    return-object v1

    .line 82
    :cond_0
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getImageDimensions(Ljava/io/File;)Landroid/util/Pair;
    .locals 1
    .param p1, "inputImage"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 347
    iget-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mImageDimensionsExtractor:Lcom/sec/internal/ims/util/picturetool/ImageDimensionsExtractor;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/picturetool/ImageDimensionsExtractor;->extract(Ljava/io/File;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method private getReadScale(JJ)I
    .locals 1
    .param p1, "size"    # J
    .param p3, "maxSize"    # J

    .line 575
    invoke-static {p1, p2, p3, p4}, Lcom/sec/internal/ims/util/picturetool/ReadScaleCalculator;->calculate(JJ)I

    move-result v0

    return v0
.end method

.method private saveBitmapToFile(Landroid/graphics/Bitmap;Ljava/io/File;ILandroid/graphics/Bitmap$CompressFormat;)V
    .locals 3
    .param p1, "sourceBitmap"    # Landroid/graphics/Bitmap;
    .param p2, "destFilePath"    # Ljava/io/File;
    .param p3, "quality"    # I
    .param p4, "format"    # Landroid/graphics/Bitmap$CompressFormat;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
        }
    .end annotation

    .line 486
    const-string v0, "data"

    const/4 v1, 0x0

    .line 489
    .local v1, "dataStream":Ljava/io/OutputStream;
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v1, v2

    .line 491
    invoke-virtual {p1, p4, p3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 492
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 494
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->closeStream(Ljava/io/Closeable;Ljava/lang/String;)V

    .line 495
    nop

    .line 496
    return-void

    .line 494
    :catchall_0
    move-exception v2

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->closeStream(Ljava/io/Closeable;Ljava/lang/String;)V

    throw v2
.end method

.method private saveBitmapToFile(Landroid/graphics/Bitmap;Ljava/io/File;ILandroid/graphics/Bitmap$CompressFormat;Landroid/util/Pair;)V
    .locals 6
    .param p1, "sourceBitmap"    # Landroid/graphics/Bitmap;
    .param p2, "destFilePath"    # Ljava/io/File;
    .param p3, "quality"    # I
    .param p4, "format"    # Landroid/graphics/Bitmap$CompressFormat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/io/File;",
            "I",
            "Landroid/graphics/Bitmap$CompressFormat;",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/sec/internal/ims/util/IThumbnailTool$ThumbCreationException;
        }
    .end annotation

    .line 463
    .local p5, "destDimensions":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Integer;>;"
    const-string v0, "data"

    const/4 v1, 0x0

    .line 464
    .local v1, "dataStream":Ljava/io/OutputStream;
    const/4 v2, 0x0

    .line 467
    .local v2, "scaledBitmap":Landroid/graphics/Bitmap;
    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v1, v3

    .line 469
    iget-object v3, p5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    .line 470
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x0

    .line 469
    invoke-static {p1, v3, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    move-object v2, v3

    .line 471
    invoke-virtual {v2, p4, p3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 472
    invoke-virtual {v2, p1}, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 473
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 474
    const/4 v2, 0x0

    .line 476
    :cond_0
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->closeStream(Ljava/io/Closeable;Ljava/lang/String;)V

    .line 479
    nop

    .line 480
    return-void

    .line 478
    :catchall_0
    move-exception v3

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->closeStream(Ljava/io/Closeable;Ljava/lang/String;)V

    throw v3
.end method


# virtual methods
.method public createCopyPaste(Ljava/io/File;Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .param p1, "originalFile"    # Ljava/io/File;
    .param p2, "destinationDirectory"    # Ljava/io/File;

    .line 237
    const-string v0, "ThumbnailTool"

    if-nez p2, :cond_0

    .line 238
    const-string v1, "destinationDirectory == null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    const/4 v0, 0x0

    return-object v0

    .line 241
    :cond_0
    nop

    .line 242
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 241
    invoke-static {v1, p2}, Lcom/sec/internal/ims/util/picturetool/UniqueFilePathResolver;->getUniqueFile(Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 244
    .local v1, "outputFile":Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createCopyPaste:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    invoke-static {p1, v1}, Lcom/sec/internal/ims/util/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 248
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public createThumb(Ljava/lang/String;Ljava/lang/String;JLandroid/os/Message;)V
    .locals 2
    .param p1, "originalFilePath"    # Ljava/lang/String;
    .param p2, "destFilePath"    # Ljava/lang/String;
    .param p3, "maxSize"    # J
    .param p5, "msg"    # Landroid/os/Message;

    .line 175
    new-instance v0, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;-><init>(Lcom/sec/internal/ims/util/ThumbnailTool$1;)V

    .line 176
    .local v0, "infor":Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$002(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 177
    invoke-static {v0, p2}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$102(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 178
    invoke-static {v0, p3, p4}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$202(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;J)J

    .line 179
    invoke-static {v0, p5}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$502(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Landroid/os/Message;)Landroid/os/Message;

    .line 180
    const/16 v1, 0x3e8

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool;->sendMessage(Landroid/os/Message;)Z

    .line 181
    return-void
.end method

.method public createThumbFromImage(Ljava/lang/String;Ljava/lang/String;JIILandroid/os/Message;)V
    .locals 2
    .param p1, "originalFile"    # Ljava/lang/String;
    .param p2, "destinationDirectory"    # Ljava/lang/String;
    .param p3, "maxSize"    # J
    .param p5, "maxWidth"    # I
    .param p6, "maxHeight"    # I
    .param p7, "msg"    # Landroid/os/Message;

    .line 198
    new-instance v0, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;-><init>(Lcom/sec/internal/ims/util/ThumbnailTool$1;)V

    .line 199
    .local v0, "infor":Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$002(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 200
    invoke-static {v0, p2}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$102(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 201
    invoke-static {v0, p3, p4}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$202(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;J)J

    .line 202
    invoke-static {v0, p7}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$502(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Landroid/os/Message;)Landroid/os/Message;

    .line 203
    invoke-static {v0, p5}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$302(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;I)I

    .line 204
    invoke-static {v0, p6}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$402(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;I)I

    .line 205
    const/16 v1, 0x3ea

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool;->sendMessage(Landroid/os/Message;)Z

    .line 207
    return-void
.end method

.method public createThumbFromImage(Ljava/lang/String;Ljava/lang/String;JLandroid/os/Message;)V
    .locals 2
    .param p1, "originalFile"    # Ljava/lang/String;
    .param p2, "destinationDirectory"    # Ljava/lang/String;
    .param p3, "maxSize"    # J
    .param p5, "msg"    # Landroid/os/Message;

    .line 186
    new-instance v0, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;-><init>(Lcom/sec/internal/ims/util/ThumbnailTool$1;)V

    .line 187
    .local v0, "infor":Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$002(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 188
    invoke-static {v0, p2}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$102(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 189
    invoke-static {v0, p3, p4}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$202(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;J)J

    .line 190
    invoke-static {v0, p5}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$502(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Landroid/os/Message;)Landroid/os/Message;

    .line 191
    const/16 v1, 0x3e9

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool;->sendMessage(Landroid/os/Message;)Z

    .line 192
    return-void
.end method

.method public createThumbFromVideo(Ljava/lang/String;Ljava/lang/String;JIILandroid/os/Message;)V
    .locals 2
    .param p1, "originalFile"    # Ljava/lang/String;
    .param p2, "destinationDirectory"    # Ljava/lang/String;
    .param p3, "maxSize"    # J
    .param p5, "maxWidth"    # I
    .param p6, "maxHeight"    # I
    .param p7, "msg"    # Landroid/os/Message;

    .line 224
    new-instance v0, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;-><init>(Lcom/sec/internal/ims/util/ThumbnailTool$1;)V

    .line 225
    .local v0, "infor":Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$002(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 226
    invoke-static {v0, p2}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$102(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 227
    invoke-static {v0, p3, p4}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$202(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;J)J

    .line 228
    invoke-static {v0, p7}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$502(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Landroid/os/Message;)Landroid/os/Message;

    .line 229
    invoke-static {v0, p5}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$302(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;I)I

    .line 230
    invoke-static {v0, p6}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$402(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;I)I

    .line 231
    const/16 v1, 0x3ec

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool;->sendMessage(Landroid/os/Message;)Z

    .line 233
    return-void
.end method

.method public createThumbFromVideo(Ljava/lang/String;Ljava/lang/String;JLandroid/os/Message;)V
    .locals 2
    .param p1, "originalFile"    # Ljava/lang/String;
    .param p2, "destinationDirectory"    # Ljava/lang/String;
    .param p3, "maxSize"    # J
    .param p5, "msg"    # Landroid/os/Message;

    .line 212
    new-instance v0, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;-><init>(Lcom/sec/internal/ims/util/ThumbnailTool$1;)V

    .line 213
    .local v0, "infor":Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$002(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 214
    invoke-static {v0, p2}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$102(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Ljava/lang/String;)Ljava/lang/String;

    .line 215
    invoke-static {v0, p3, p4}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$202(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;J)J

    .line 216
    invoke-static {v0, p5}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$502(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;Landroid/os/Message;)Landroid/os/Message;

    .line 217
    const/16 v1, 0x3eb

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/util/ThumbnailTool;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/ThumbnailTool;->sendMessage(Landroid/os/Message;)Z

    .line 218
    return-void
.end method

.method public getThumbSavedDirectory()Ljava/lang/String;
    .locals 4

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mSavedDir:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 161
    sget-object v0, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 162
    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 163
    .local v0, "file":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".rcs_thumbnail"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    .line 164
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 165
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mSavedDir:Ljava/lang/String;

    .line 167
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getThumbSavedDirectory: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mSavedDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ThumbnailTool"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    .end local v0    # "file":Ljava/io/File;
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/util/ThumbnailTool;->mSavedDir:Ljava/lang/String;

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 99
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;

    .line 100
    .local v0, "infor":Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;
    const/4 v1, 0x0

    .line 102
    .local v1, "thumbnailPath":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleMessage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ThumbnailTool"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    .line 140
    const-string v2, "Unsupport file format!!!"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 135
    :pswitch_0
    new-instance v5, Ljava/io/File;

    .line 136
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/io/File;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 137
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$200(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)J

    move-result-wide v7

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$300(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)I

    move-result v9

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$400(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)I

    move-result v10

    .line 135
    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromVideo(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v1

    .line 138
    goto/16 :goto_0

    .line 130
    :pswitch_1
    new-instance v3, Ljava/io/File;

    .line 131
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 132
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$200(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)J

    move-result-wide v5

    const v7, 0x7fffffff

    const v8, 0x7fffffff

    .line 130
    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromVideo(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v1

    .line 133
    goto/16 :goto_0

    .line 125
    :pswitch_2
    new-instance v3, Ljava/io/File;

    .line 126
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 127
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$200(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)J

    move-result-wide v5

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$300(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)I

    move-result v7

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$400(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)I

    move-result v8

    .line 125
    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromImage(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v1

    .line 128
    goto/16 :goto_0

    .line 120
    :pswitch_3
    new-instance v3, Ljava/io/File;

    .line 121
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$200(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)J

    move-result-wide v5

    const v7, 0x7fffffff

    const v8, 0x7fffffff

    .line 120
    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromImage(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v1

    .line 123
    goto/16 :goto_0

    .line 105
    :pswitch_4
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/util/ThumbnailTool;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 106
    .local v2, "fileExtension":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleMessage: original="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", fileExtension="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", dest="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 106
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    sget-object v3, Lcom/sec/internal/ims/util/ThumbnailTool;->IMAGE_EXTENSIONS:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 110
    new-instance v5, Ljava/io/File;

    .line 111
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/io/File;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$200(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)J

    move-result-wide v7

    const v9, 0x7fffffff

    const v10, 0x7fffffff

    .line 110
    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromImage(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 113
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/util/ThumbnailTool;->VIDEO_EXTENSIONS:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 114
    new-instance v5, Ljava/io/File;

    .line 115
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$000(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/io/File;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$100(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 116
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$200(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)J

    move-result-wide v7

    const v9, 0x7fffffff

    const v10, 0x7fffffff

    .line 114
    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/sec/internal/ims/util/ThumbnailTool;->createThumbFromVideo(Ljava/io/File;Ljava/io/File;JII)Ljava/lang/String;

    move-result-object v1

    .line 142
    .end local v2    # "fileExtension":Ljava/lang/String;
    :cond_1
    :goto_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$500(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Landroid/os/Message;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 143
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$500(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Landroid/os/Message;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/sec/internal/ims/util/AsyncResult;

    .line 144
    invoke-static {v0}, Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;->access$500(Lcom/sec/internal/ims/util/ThumbnailTool$ThumbnailInfor;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 146
    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isSupported(Ljava/lang/String;)Z
    .locals 2
    .param p1, "type"    # Ljava/lang/String;

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The thumbnailFile type is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ThumbnailTool"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    const-string v0, "image"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "video"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 152
    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
