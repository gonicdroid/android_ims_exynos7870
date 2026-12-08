.class public interface abstract Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor;
.super Ljava/lang/Object;
.source "IVideoPreviewExtractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;
    }
.end annotation


# virtual methods
.method public abstract extract(Ljava/io/File;Ljava/io/File;)Lcom/sec/internal/ims/util/picturetool/IVideoPreviewExtractor$IVideoPreview;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;,
            Ljava/io/IOException;
        }
    .end annotation
.end method
