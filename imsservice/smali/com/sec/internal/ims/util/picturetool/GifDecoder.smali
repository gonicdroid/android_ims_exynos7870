.class public Lcom/sec/internal/ims/util/picturetool/GifDecoder;
.super Ljava/lang/Object;
.source "GifDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;
    }
.end annotation


# static fields
.field public static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_FRAMES:I = 0x32

.field protected static final MAX_STACK_SIZE:I = 0x1000

.field public static final STATUS_FORMAT_ERROR:I = 0x1

.field public static final STATUS_OK:I = 0x0

.field public static final STATUS_OPEN_ERROR:I = 0x2


# instance fields
.field protected act:[I

.field protected bgColor:I

.field protected bgIndex:I

.field protected block:[B

.field protected blockSize:I

.field protected delay:I

.field protected dispose:I

.field protected frameCount:I

.field protected frames:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;",
            ">;"
        }
    .end annotation
.end field

.field protected gct:[I

.field protected gctFlag:Z

.field protected gctSize:I

.field protected height:I

.field protected ih:I

.field protected image:Landroid/graphics/Bitmap;

.field protected in:Ljava/io/InputStream;

.field protected interlace:Z

.field protected iw:I

.field protected ix:I

.field protected iy:I

.field protected lastBgColor:I

.field protected lastBitmap:Landroid/graphics/Bitmap;

.field protected lastDispose:I

.field protected lct:[I

.field protected lctFlag:Z

.field protected lctSize:I

.field protected loopCount:I

.field protected lrh:I

.field protected lrw:I

.field protected lrx:I

.field protected lry:I

.field protected pixelAspect:I

.field protected pixelStack:[B

.field protected pixels:[B

.field protected prefix:[S

.field protected status:I

.field protected suffix:[B

.field protected transIndex:I

.field protected transparency:Z

.field protected width:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    const-class v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->loopCount:I

    .line 78
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->block:[B

    .line 79
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    .line 81
    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->dispose:I

    .line 83
    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastDispose:I

    .line 84
    iput-boolean v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transparency:Z

    .line 85
    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->delay:I

    return-void
.end method


# virtual methods
.method public clean()V
    .locals 4

    .line 748
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    .line 749
    .local v0, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 750
    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;

    iget-object v2, v2, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 751
    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;->image:Landroid/graphics/Bitmap;

    .line 749
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 753
    .end local v1    # "i":I
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->clear()V

    .line 754
    return-void
.end method

.method protected decodeBitmapData()V
    .locals 28

    .line 328
    move-object/from16 v0, p0

    const/4 v1, -0x1

    .line 329
    .local v1, "nullCode":I
    iget v2, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iw:I

    iget v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ih:I

    mul-int/2addr v2, v3

    .line 332
    .local v2, "npix":I
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixels:[B

    if-eqz v3, :cond_0

    array-length v3, v3

    if-ge v3, v2, :cond_1

    .line 333
    :cond_0
    new-array v3, v2, [B

    iput-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixels:[B

    .line 335
    :cond_1
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->prefix:[S

    const/16 v4, 0x1000

    if-nez v3, :cond_2

    .line 336
    new-array v3, v4, [S

    iput-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->prefix:[S

    .line 338
    :cond_2
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->suffix:[B

    if-nez v3, :cond_3

    .line 339
    new-array v3, v4, [B

    iput-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->suffix:[B

    .line 341
    :cond_3
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    if-nez v3, :cond_4

    .line 342
    const/16 v3, 0x1001

    new-array v3, v3, [B

    iput-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    .line 345
    :cond_4
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v3

    .line 346
    .local v3, "data_size":I
    const/4 v5, 0x1

    shl-int v6, v5, v3

    .line 347
    .local v6, "clear":I
    add-int/lit8 v7, v6, 0x1

    .line 348
    .local v7, "end_of_information":I
    add-int/lit8 v8, v6, 0x2

    .line 349
    .local v8, "available":I
    move v9, v1

    .line 350
    .local v9, "old_code":I
    add-int/lit8 v10, v3, 0x1

    .line 351
    .local v10, "code_size":I
    shl-int v11, v5, v10

    sub-int/2addr v11, v5

    .line 352
    .local v11, "code_mask":I
    const/4 v12, 0x0

    .local v12, "code":I
    :goto_0
    const/4 v13, 0x0

    if-ge v12, v6, :cond_5

    .line 353
    iget-object v14, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->prefix:[S

    aput-short v13, v14, v12

    .line 354
    iget-object v13, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->suffix:[B

    int-to-byte v14, v12

    aput-byte v14, v13, v12

    .line 352
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 357
    :cond_5
    move v14, v13

    .local v14, "bi":I
    move v15, v13

    .local v15, "pi":I
    move/from16 v16, v13

    .local v16, "top":I
    move/from16 v17, v13

    .local v17, "first":I
    move/from16 v18, v13

    .local v18, "count":I
    move/from16 v19, v13

    .local v19, "bits":I
    move/from16 v20, v13

    .line 358
    .local v20, "datum":I
    const/16 v21, 0x0

    move v13, v9

    move/from16 v4, v17

    move/from16 v9, v19

    move/from16 v27, v14

    move v14, v8

    move/from16 v8, v21

    move/from16 v21, v15

    move/from16 v15, v27

    .end local v17    # "first":I
    .end local v19    # "bits":I
    .local v4, "first":I
    .local v8, "i":I
    .local v9, "bits":I
    .local v13, "old_code":I
    .local v14, "available":I
    .local v15, "bi":I
    .local v21, "pi":I
    :goto_1
    if-ge v8, v2, :cond_13

    .line 359
    if-nez v16, :cond_12

    .line 360
    if-ge v9, v10, :cond_8

    .line 362
    if-nez v18, :cond_7

    .line 364
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readBlock()I

    move-result v18

    .line 365
    if-gtz v18, :cond_6

    .line 366
    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v26, v6

    goto/16 :goto_6

    .line 368
    :cond_6
    const/4 v15, 0x0

    .line 370
    :cond_7
    iget-object v5, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->block:[B

    aget-byte v5, v5, v15

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v9

    add-int v20, v20, v5

    .line 371
    add-int/lit8 v9, v9, 0x8

    .line 372
    const/4 v5, 0x1

    add-int/2addr v15, v5

    .line 373
    add-int/lit8 v18, v18, -0x1

    .line 374
    const/4 v5, 0x1

    goto :goto_1

    .line 377
    :cond_8
    and-int v12, v20, v11

    .line 378
    shr-int v20, v20, v10

    .line 379
    sub-int/2addr v9, v10

    .line 381
    if-gt v12, v14, :cond_11

    if-ne v12, v7, :cond_9

    .line 382
    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v23, v4

    move/from16 v26, v6

    goto/16 :goto_4

    .line 384
    :cond_9
    if-ne v12, v6, :cond_a

    .line 386
    add-int/lit8 v10, v3, 0x1

    .line 387
    const/4 v5, 0x1

    shl-int v22, v5, v10

    add-int/lit8 v11, v22, -0x1

    .line 388
    add-int/lit8 v14, v6, 0x2

    .line 389
    move v13, v1

    .line 390
    goto :goto_1

    .line 392
    :cond_a
    const/4 v5, 0x1

    if-ne v13, v1, :cond_b

    .line 393
    iget-object v5, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    add-int/lit8 v23, v16, 0x1

    move/from16 v24, v1

    .end local v1    # "nullCode":I
    .end local v16    # "top":I
    .local v23, "top":I
    .local v24, "nullCode":I
    iget-object v1, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->suffix:[B

    aget-byte v1, v1, v12

    aput-byte v1, v5, v16

    .line 394
    move v13, v12

    .line 395
    move v4, v12

    .line 396
    move/from16 v16, v23

    move/from16 v1, v24

    const/4 v5, 0x1

    goto :goto_1

    .line 398
    .end local v23    # "top":I
    .end local v24    # "nullCode":I
    .restart local v1    # "nullCode":I
    .restart local v16    # "top":I
    :cond_b
    move/from16 v24, v1

    .end local v1    # "nullCode":I
    .restart local v24    # "nullCode":I
    move v1, v12

    .line 399
    .local v1, "in_code":I
    if-ne v12, v14, :cond_c

    .line 400
    iget-object v5, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    add-int/lit8 v23, v16, 0x1

    move/from16 v25, v3

    .end local v3    # "data_size":I
    .end local v16    # "top":I
    .restart local v23    # "top":I
    .local v25, "data_size":I
    int-to-byte v3, v4

    aput-byte v3, v5, v16

    .line 401
    move v3, v13

    move v12, v3

    move/from16 v16, v23

    .end local v12    # "code":I
    .local v3, "code":I
    goto :goto_2

    .line 399
    .end local v23    # "top":I
    .end local v25    # "data_size":I
    .local v3, "data_size":I
    .restart local v12    # "code":I
    .restart local v16    # "top":I
    :cond_c
    move/from16 v25, v3

    .line 403
    .end local v3    # "data_size":I
    .restart local v25    # "data_size":I
    :goto_2
    if-le v12, v6, :cond_d

    .line 404
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    add-int/lit8 v5, v16, 0x1

    move/from16 v23, v4

    .end local v4    # "first":I
    .end local v16    # "top":I
    .local v5, "top":I
    .local v23, "first":I
    iget-object v4, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->suffix:[B

    aget-byte v4, v4, v12

    aput-byte v4, v3, v16

    .line 405
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->prefix:[S

    aget-short v12, v3, v12

    move/from16 v16, v5

    move/from16 v4, v23

    goto :goto_2

    .line 407
    .end local v5    # "top":I
    .end local v23    # "first":I
    .restart local v4    # "first":I
    .restart local v16    # "top":I
    :cond_d
    move/from16 v23, v4

    .end local v4    # "first":I
    .restart local v23    # "first":I
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->suffix:[B

    aget-byte v4, v3, v12

    and-int/lit16 v4, v4, 0xff

    .line 409
    .end local v23    # "first":I
    .restart local v4    # "first":I
    const/16 v5, 0x1000

    if-lt v14, v5, :cond_e

    .line 410
    move/from16 v26, v6

    goto :goto_6

    .line 412
    :cond_e
    iget-object v5, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    add-int/lit8 v23, v16, 0x1

    move/from16 v26, v6

    .end local v6    # "clear":I
    .end local v16    # "top":I
    .local v23, "top":I
    .local v26, "clear":I
    int-to-byte v6, v4

    aput-byte v6, v5, v16

    .line 413
    iget-object v5, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->prefix:[S

    int-to-short v6, v13

    aput-short v6, v5, v14

    .line 414
    int-to-byte v5, v4

    aput-byte v5, v3, v14

    .line 415
    add-int/lit8 v14, v14, 0x1

    .line 416
    and-int v3, v14, v11

    if-nez v3, :cond_f

    const/16 v3, 0x1000

    if-ge v14, v3, :cond_10

    .line 418
    add-int/lit8 v10, v10, 0x1

    .line 419
    add-int/2addr v11, v14

    goto :goto_3

    .line 416
    :cond_f
    const/16 v3, 0x1000

    .line 421
    :cond_10
    :goto_3
    move v5, v1

    move v13, v5

    move/from16 v16, v23

    .end local v13    # "old_code":I
    .local v5, "old_code":I
    goto :goto_5

    .line 381
    .end local v5    # "old_code":I
    .end local v23    # "top":I
    .end local v24    # "nullCode":I
    .end local v25    # "data_size":I
    .end local v26    # "clear":I
    .local v1, "nullCode":I
    .restart local v3    # "data_size":I
    .restart local v6    # "clear":I
    .restart local v13    # "old_code":I
    .restart local v16    # "top":I
    :cond_11
    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v23, v4

    move/from16 v26, v6

    .line 428
    .end local v1    # "nullCode":I
    .end local v3    # "data_size":I
    .end local v4    # "first":I
    .end local v6    # "clear":I
    .local v23, "first":I
    .restart local v24    # "nullCode":I
    .restart local v25    # "data_size":I
    .restart local v26    # "clear":I
    :goto_4
    move/from16 v4, v23

    goto :goto_6

    .line 359
    .end local v23    # "first":I
    .end local v24    # "nullCode":I
    .end local v25    # "data_size":I
    .end local v26    # "clear":I
    .restart local v1    # "nullCode":I
    .restart local v3    # "data_size":I
    .restart local v4    # "first":I
    .restart local v6    # "clear":I
    :cond_12
    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v23, v4

    move/from16 v26, v6

    const/16 v3, 0x1000

    .line 424
    .end local v1    # "nullCode":I
    .end local v3    # "data_size":I
    .end local v6    # "clear":I
    .restart local v24    # "nullCode":I
    .restart local v25    # "data_size":I
    .restart local v26    # "clear":I
    :goto_5
    add-int/lit8 v16, v16, -0x1

    .line 425
    iget-object v1, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixels:[B

    add-int/lit8 v5, v21, 0x1

    .end local v21    # "pi":I
    .local v5, "pi":I
    iget-object v6, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelStack:[B

    aget-byte v6, v6, v16

    aput-byte v6, v1, v21

    .line 426
    add-int/lit8 v8, v8, 0x1

    move/from16 v21, v5

    move/from16 v1, v24

    move/from16 v3, v25

    move/from16 v6, v26

    const/4 v5, 0x1

    goto/16 :goto_1

    .line 358
    .end local v5    # "pi":I
    .end local v24    # "nullCode":I
    .end local v25    # "data_size":I
    .end local v26    # "clear":I
    .restart local v1    # "nullCode":I
    .restart local v3    # "data_size":I
    .restart local v6    # "clear":I
    .restart local v21    # "pi":I
    :cond_13
    move/from16 v24, v1

    move/from16 v25, v3

    move/from16 v23, v4

    move/from16 v26, v6

    .line 428
    .end local v1    # "nullCode":I
    .end local v3    # "data_size":I
    .end local v6    # "clear":I
    .restart local v24    # "nullCode":I
    .restart local v25    # "data_size":I
    .restart local v26    # "clear":I
    :goto_6
    move/from16 v1, v21

    .end local v8    # "i":I
    .local v1, "i":I
    :goto_7
    if-ge v1, v2, :cond_14

    .line 429
    iget-object v3, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixels:[B

    const/4 v5, 0x0

    aput-byte v5, v3, v1

    .line 428
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 431
    :cond_14
    return-void
.end method

.method protected err()Z
    .locals 1

    .line 437
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getFrame(I)Landroid/graphics/Bitmap;
    .locals 2
    .param p1, "n"    # I

    .line 248
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    .line 249
    return-object v1

    .line 252
    :cond_0
    rem-int/2addr p1, v0

    .line 254
    if-ltz p1, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    goto :goto_0

    .line 259
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;

    iget-object v0, v0, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;->image:Landroid/graphics/Bitmap;

    return-object v0

    .line 256
    :cond_2
    :goto_0
    return-object v1
.end method

.method public getFrames()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector<",
            "Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;",
            ">;"
        }
    .end annotation

    .line 757
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    return-object v0
.end method

.method protected init()V
    .locals 1

    .line 444
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    .line 445
    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    .line 446
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    .line 447
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gct:[I

    .line 448
    iput-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lct:[I

    .line 449
    return-void
.end method

.method protected read()I
    .locals 3

    .line 455
    const/4 v0, 0x0

    .line 457
    .local v0, "curByte":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 460
    goto :goto_0

    .line 458
    :catch_0
    move-exception v1

    .line 459
    .local v1, "e":Ljava/lang/Exception;
    const/4 v2, 0x1

    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    .line 461
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return v0
.end method

.method public read(Ljava/lang/String;)I
    .locals 5
    .param p1, "path"    # Ljava/lang/String;

    .line 295
    const-string v0, "Could not close stream"

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->init()V

    .line 297
    const/4 v1, 0x0

    .line 299
    .local v1, "is":Ljava/io/InputStream;
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    .line 301
    iput-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->in:Ljava/io/InputStream;

    .line 302
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readHeader()V

    .line 303
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v2

    if-nez v2, :cond_0

    .line 304
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readContents()V

    .line 305
    iget v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    if-gez v2, :cond_0

    .line 306
    const/4 v2, 0x1

    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 313
    :cond_0
    nop

    .line 314
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 318
    :cond_1
    :goto_0
    goto :goto_1

    .line 316
    :catch_0
    move-exception v2

    .line 317
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 319
    .end local v2    # "e":Ljava/lang/Exception;
    goto :goto_1

    .line 312
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 309
    :catch_1
    move-exception v2

    .line 310
    .local v2, "e":Ljava/io/FileNotFoundException;
    const/4 v3, 0x2

    :try_start_2
    iput v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 313
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    if-eqz v1, :cond_1

    .line 314
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 321
    :goto_1
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    return v0

    .line 313
    :goto_2
    if-eqz v1, :cond_2

    .line 314
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    .line 316
    :catch_2
    move-exception v3

    .line 317
    .local v3, "e":Ljava/lang/Exception;
    sget-object v4, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    .line 318
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_2
    :goto_3
    nop

    :goto_4
    throw v2
.end method

.method protected readBitmap()V
    .locals 8

    .line 629
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ix:I

    .line 630
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iy:I

    .line 631
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iw:I

    .line 632
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ih:I

    .line 633
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v0

    .line 634
    .local v0, "packed":I
    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput-boolean v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lctFlag:Z

    .line 635
    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    and-int/lit8 v1, v0, 0x7

    add-int/2addr v1, v3

    int-to-double v6, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-int v1, v4

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lctSize:I

    .line 639
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->interlace:Z

    .line 640
    iget-boolean v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lctFlag:Z

    if-eqz v1, :cond_2

    .line 641
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lctSize:I

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readColorTable(I)[I

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lct:[I

    .line 642
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lct:[I

    iput-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->act:[I

    goto :goto_2

    .line 644
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gct:[I

    iput-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->act:[I

    .line 645
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->bgIndex:I

    iget v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transIndex:I

    if-ne v1, v4, :cond_3

    .line 646
    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->bgColor:I

    .line 649
    :cond_3
    :goto_2
    const/4 v1, 0x0

    .line 650
    .local v1, "save":I
    iget-object v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->act:[I

    if-nez v4, :cond_4

    .line 651
    iput v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    .line 652
    return-void

    .line 654
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 655
    return-void

    .line 657
    :cond_5
    iget-boolean v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transparency:Z

    if-eqz v4, :cond_6

    .line 658
    iget-object v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->act:[I

    iget v5, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transIndex:I

    aget v1, v4, v5

    .line 659
    aput v2, v4, v5

    .line 661
    :cond_6
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->decodeBitmapData()V

    .line 662
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->skip()V

    .line 663
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 664
    return-void

    .line 666
    :cond_7
    iget v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    .line 668
    iget v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->width:I

    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->height:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    .line 669
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->setPixels()V

    .line 670
    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frames:Ljava/util/Vector;

    new-instance v3, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;

    iget-object v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    iget v5, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->delay:I

    invoke-direct {v3, v4, v5}, Lcom/sec/internal/ims/util/picturetool/GifDecoder$GifFrame;-><init>(Landroid/graphics/Bitmap;I)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 672
    iget-boolean v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transparency:Z

    if-eqz v2, :cond_8

    .line 673
    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->act:[I

    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transIndex:I

    aput v1, v2, v3

    .line 675
    :cond_8
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->resetFrame()V

    .line 676
    return-void
.end method

.method protected readBlock()I
    .locals 4

    .line 470
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    .line 471
    const/4 v0, 0x0

    .line 472
    .local v0, "n":I
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    if-lez v1, :cond_2

    .line 475
    :goto_0
    :try_start_0
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    if-ge v0, v1, :cond_1

    .line 476
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->in:Ljava/io/InputStream;

    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->block:[B

    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    sub-int/2addr v3, v0

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 477
    .local v1, "count":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 478
    goto :goto_1

    .line 480
    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    .line 484
    .end local v1    # "count":I
    :cond_1
    :goto_1
    goto :goto_2

    .line 482
    :catch_0
    move-exception v1

    .line 483
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 485
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    if-ge v0, v1, :cond_2

    .line 486
    const/4 v1, 0x1

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    .line 489
    :cond_2
    return v0
.end method

.method protected readColorTable(I)[I
    .locals 12
    .param p1, "ncolors"    # I

    .line 499
    mul-int/lit8 v0, p1, 0x3

    .line 500
    .local v0, "nbytes":I
    const/4 v1, 0x0

    .line 501
    .local v1, "tab":[I
    new-array v2, v0, [B

    .line 502
    .local v2, "c":[B
    const/4 v3, 0x0

    .line 504
    .local v3, "n":I
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v3, v4

    .line 507
    goto :goto_0

    .line 505
    :catch_0
    move-exception v4

    .line 506
    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 508
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_0
    if-ge v3, v0, :cond_0

    .line 509
    const/4 v4, 0x1

    iput v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    goto :goto_2

    .line 511
    :cond_0
    const/16 v4, 0x100

    new-array v1, v4, [I

    .line 512
    const/4 v4, 0x0

    .line 513
    .local v4, "i":I
    const/4 v5, 0x0

    .line 514
    .local v5, "j":I
    :goto_1
    if-ge v4, p1, :cond_1

    .line 515
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "j":I
    .local v6, "j":I
    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    .line 516
    .local v5, "r":I
    add-int/lit8 v7, v6, 0x1

    .end local v6    # "j":I
    .local v7, "j":I
    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    .line 517
    .local v6, "g":I
    add-int/lit8 v8, v7, 0x1

    .end local v7    # "j":I
    .local v8, "j":I
    aget-byte v7, v2, v7

    and-int/lit16 v7, v7, 0xff

    .line 518
    .local v7, "b":I
    add-int/lit8 v9, v4, 0x1

    .end local v4    # "i":I
    .local v9, "i":I
    const/high16 v10, -0x1000000

    shl-int/lit8 v11, v5, 0x10

    or-int/2addr v10, v11

    shl-int/lit8 v11, v6, 0x8

    or-int/2addr v10, v11

    or-int/2addr v10, v7

    aput v10, v1, v4

    .line 519
    .end local v5    # "r":I
    .end local v6    # "g":I
    .end local v7    # "b":I
    move v5, v8

    move v4, v9

    goto :goto_1

    .line 521
    .end local v8    # "j":I
    .end local v9    # "i":I
    :cond_1
    :goto_2
    return-object v1
.end method

.method protected readContents()V
    .locals 6

    .line 529
    const/4 v0, 0x0

    .line 530
    .local v0, "done":Z
    :goto_0
    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v1

    if-nez v1, :cond_a

    .line 531
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v1

    .line 532
    .local v1, "code":I
    sget-object v2, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "code="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    const/16 v2, 0x21

    const/4 v3, 0x1

    if-eq v1, v2, :cond_3

    const/16 v2, 0x2c

    if-eq v1, v2, :cond_1

    const/16 v2, 0x3b

    if-eq v1, v2, :cond_0

    .line 578
    iput v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    goto :goto_2

    .line 574
    :cond_0
    const/4 v0, 0x1

    .line 575
    goto :goto_2

    .line 535
    :cond_1
    iget v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    const/16 v3, 0x32

    if-ge v2, v3, :cond_2

    .line 536
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readBitmap()V

    goto :goto_2

    .line 538
    :cond_2
    return-void

    .line 542
    :cond_3
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v1

    .line 543
    if-eq v1, v3, :cond_9

    const/16 v2, 0xf9

    if-eq v1, v2, :cond_8

    const/16 v2, 0xfe

    if-eq v1, v2, :cond_7

    const/16 v2, 0xff

    if-eq v1, v2, :cond_4

    .line 570
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->skip()V

    .line 572
    goto :goto_2

    .line 548
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readBlock()I

    .line 550
    const/16 v2, 0xb

    new-array v3, v2, [C

    .line 551
    .local v3, "appc":[C
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-ge v4, v2, :cond_5

    .line 552
    iget-object v5, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->block:[B

    aget-byte v5, v5, v4

    int-to-char v5, v5

    aput-char v5, v3, v4

    .line 551
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 555
    .end local v4    # "i":I
    :cond_5
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([C)V

    .line 557
    .local v2, "app":Ljava/lang/String;
    const-string v4, "NETSCAPE2.0"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 558
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readNetscapeExt()V

    goto :goto_2

    .line 560
    :cond_6
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->skip()V

    .line 562
    goto :goto_2

    .line 564
    .end local v2    # "app":Ljava/lang/String;
    .end local v3    # "appc":[C
    :cond_7
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->skip()V

    .line 565
    goto :goto_2

    .line 545
    :cond_8
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readGraphicControlExt()V

    .line 546
    goto :goto_2

    .line 567
    :cond_9
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->skip()V

    .line 568
    nop

    .line 580
    .end local v1    # "code":I
    :goto_2
    goto/16 :goto_0

    .line 581
    :cond_a
    return-void
.end method

.method protected readGraphicControlExt()V
    .locals 3

    .line 587
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    .line 588
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v0

    .line 589
    .local v0, "packed":I
    and-int/lit8 v1, v0, 0x1c

    shr-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->dispose:I

    .line 590
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->dispose:I

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 591
    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->dispose:I

    .line 593
    :cond_0
    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transparency:Z

    .line 594
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v1

    mul-int/lit8 v1, v1, 0xa

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->delay:I

    .line 595
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transIndex:I

    .line 596
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    .line 597
    return-void
.end method

.method protected readHeader()V
    .locals 5

    .line 604
    const/4 v0, 0x6

    new-array v1, v0, [C

    .line 606
    .local v1, "idc":[C
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 607
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v3

    int-to-char v3, v3

    aput-char v3, v1, v2

    .line 606
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 610
    .end local v2    # "i":I
    :cond_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    .line 611
    .local v0, "ids":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "readHeader: start="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    const-string v2, "GIF"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 613
    const/4 v2, 0x1

    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->status:I

    .line 614
    return-void

    .line 616
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readLSD()V

    .line 617
    iget-boolean v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gctFlag:Z

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v2

    if-nez v2, :cond_2

    .line 618
    iget v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gctSize:I

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readColorTable(I)[I

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gct:[I

    .line 619
    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gct:[I

    if-eqz v2, :cond_2

    .line 620
    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->bgIndex:I

    aget v2, v2, v3

    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->bgColor:I

    .line 623
    :cond_2
    return-void
.end method

.method protected readLSD()V
    .locals 4

    .line 683
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->width:I

    .line 684
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readShort()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->height:I

    .line 685
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "w="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", h="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GifDecoder"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v0

    .line 688
    .local v0, "packed":I
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gctFlag:Z

    .line 691
    const/4 v1, 0x2

    and-int/lit8 v2, v0, 0x7

    shl-int/2addr v1, v2

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gctSize:I

    .line 692
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->bgIndex:I

    .line 693
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v1

    iput v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelAspect:I

    .line 694
    sget-object v1, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pixelAspect="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixelAspect:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", gctSize="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gctSize:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", gctFlag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->gctFlag:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    return-void
.end method

.method protected readNetscapeExt()V
    .locals 3

    .line 703
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readBlock()I

    .line 704
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->block:[B

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 706
    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    .line 707
    .local v1, "b1":I
    const/4 v2, 0x2

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 708
    .local v0, "b2":I
    shl-int/lit8 v2, v0, 0x8

    or-int/2addr v2, v1

    iput v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->loopCount:I

    .line 710
    .end local v0    # "b2":I
    .end local v1    # "b1":I
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    if-lez v0, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 711
    :cond_2
    return-void
.end method

.method protected readShort()I
    .locals 2

    .line 718
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v0

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->read()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method protected resetFrame()V
    .locals 1

    .line 725
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->dispose:I

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastDispose:I

    .line 726
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ix:I

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lrx:I

    .line 727
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iy:I

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lry:I

    .line 728
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iw:I

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lrw:I

    .line 729
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ih:I

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lrh:I

    .line 730
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastBitmap:Landroid/graphics/Bitmap;

    .line 731
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->bgColor:I

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastBgColor:I

    .line 732
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->dispose:I

    .line 733
    iput-boolean v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transparency:Z

    .line 734
    iput v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->delay:I

    .line 735
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lct:[I

    .line 736
    return-void
.end method

.method protected setPixels()V
    .locals 14

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    .line 161
    .local v0, "dest":[I
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastDispose:I

    const/4 v9, 0x3

    const/4 v10, 0x2

    if-lez v1, :cond_4

    .line 162
    if-ne v1, v9, :cond_1

    .line 164
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->frameCount:I

    sub-int/2addr v1, v10

    .line 165
    .local v1, "n":I
    if-lez v1, :cond_0

    .line 166
    add-int/lit8 v2, v1, -0x1

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->getFrame(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastBitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 168
    :cond_0
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastBitmap:Landroid/graphics/Bitmap;

    .line 171
    .end local v1    # "n":I
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    .line 172
    const/4 v3, 0x0

    iget v7, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->width:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget v8, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->height:I

    move-object v2, v0

    move v4, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 174
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastDispose:I

    if-ne v1, v10, :cond_4

    .line 176
    const/4 v1, 0x0

    .line 177
    .local v1, "c":I
    iget-boolean v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->transparency:Z

    if-nez v2, :cond_2

    .line 178
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lastBgColor:I

    .line 180
    :cond_2
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lrh:I

    if-ge v2, v3, :cond_4

    .line 181
    iget v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lry:I

    add-int/2addr v3, v2

    iget v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->width:I

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lrx:I

    add-int/2addr v3, v4

    .line 182
    .local v3, "n1":I
    iget v4, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->lrw:I

    add-int/2addr v4, v3

    .line 183
    .local v4, "n2":I
    move v5, v3

    .local v5, "k":I
    :goto_2
    if-ge v5, v4, :cond_3

    .line 184
    aput v1, v0, v5

    .line 183
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 180
    .end local v3    # "n1":I
    .end local v4    # "n2":I
    .end local v5    # "k":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 191
    .end local v1    # "c":I
    .end local v2    # "i":I
    :cond_4
    const/4 v1, 0x1

    .line 192
    .local v1, "pass":I
    const/16 v2, 0x8

    .line 193
    .local v2, "inc":I
    const/4 v3, 0x0

    .line 194
    .local v3, "iline":I
    const/4 v4, 0x0

    move v11, v1

    move v12, v2

    move v13, v3

    .end local v1    # "pass":I
    .end local v2    # "inc":I
    .end local v3    # "iline":I
    .local v4, "i":I
    .local v11, "pass":I
    .local v12, "inc":I
    .local v13, "iline":I
    :goto_3
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ih:I

    if-ge v4, v1, :cond_d

    .line 195
    move v2, v4

    .line 196
    .local v2, "line":I
    iget-boolean v3, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->interlace:Z

    if-eqz v3, :cond_9

    .line 197
    if-lt v13, v1, :cond_8

    .line 198
    add-int/lit8 v11, v11, 0x1

    .line 199
    if-eq v11, v10, :cond_7

    if-eq v11, v9, :cond_6

    const/4 v1, 0x4

    if-eq v11, v1, :cond_5

    goto :goto_4

    .line 208
    :cond_5
    const/4 v13, 0x1

    .line 209
    const/4 v12, 0x2

    .line 210
    goto :goto_4

    .line 204
    :cond_6
    const/4 v13, 0x2

    .line 205
    const/4 v12, 0x4

    .line 206
    goto :goto_4

    .line 201
    :cond_7
    const/4 v13, 0x4

    .line 215
    :cond_8
    :goto_4
    move v2, v13

    .line 216
    add-int/2addr v13, v12

    .line 218
    :cond_9
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iy:I

    add-int/2addr v2, v1

    .line 219
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->height:I

    if-ge v2, v1, :cond_c

    .line 220
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->width:I

    mul-int v3, v2, v1

    .line 221
    .local v3, "k":I
    iget v5, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->ix:I

    add-int/2addr v5, v3

    .line 222
    .local v5, "dx":I
    iget v6, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iw:I

    add-int/2addr v6, v5

    .line 223
    .local v6, "dlim":I
    add-int v7, v3, v1

    if-ge v7, v6, :cond_a

    .line 224
    add-int v6, v3, v1

    .line 226
    :cond_a
    iget v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->iw:I

    mul-int/2addr v1, v4

    .line 227
    .local v1, "sx":I
    :goto_5
    if-ge v5, v6, :cond_c

    .line 229
    iget-object v7, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->pixels:[B

    add-int/lit8 v8, v1, 0x1

    .end local v1    # "sx":I
    .local v8, "sx":I
    aget-byte v1, v7, v1

    and-int/lit16 v1, v1, 0xff

    .line 230
    .local v1, "index":I
    iget-object v7, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->act:[I

    aget v7, v7, v1

    .line 231
    .local v7, "c":I
    if-eqz v7, :cond_b

    .line 232
    aput v7, v0, v5

    .line 234
    :cond_b
    nop

    .end local v1    # "index":I
    .end local v7    # "c":I
    add-int/lit8 v5, v5, 0x1

    .line 235
    move v1, v8

    goto :goto_5

    .line 194
    .end local v2    # "line":I
    .end local v3    # "k":I
    .end local v5    # "dx":I
    .end local v6    # "dlim":I
    .end local v8    # "sx":I
    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 238
    .end local v4    # "i":I
    :cond_d
    iget-object v1, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    iget-object v2, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->image:Landroid/graphics/Bitmap;

    .line 239
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 238
    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 240
    return-void
.end method

.method protected skip()V
    .locals 1

    .line 743
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->readBlock()I

    .line 744
    iget v0, p0, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->blockSize:I

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/picturetool/GifDecoder;->err()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 745
    :cond_1
    return-void
.end method
