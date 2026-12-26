.class public interface abstract Lcom/mady/mmusic/ui/SongAdapter$OnSongClickListener;
.super Ljava/lang/Object;
.source "SongAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mady/mmusic/ui/SongAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSongClickListener"
.end annotation


# virtual methods
.method public abstract onFavoriteToggle(Lcom/mady/mmusic/model/Song;I)V
.end method

.method public abstract onSongClick(Lcom/mady/mmusic/model/Song;I)V
.end method
