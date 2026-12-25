.method public handleMessage(Landroid/os/Message;)V
    .registers 33

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v1, "key_auto_music_play_remove"

    const-string v2, "xboom"

    const-string v11, "last_deviceaddress"

    const/4 v12, 0x0

    const/4 v13, 0x1

    :try_start_c
    iget v14, v8, Landroid/os/Message;->what:I
    :try_end_e
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_e} :catch_2c

    const-wide/16 v5, 0xbb8

    const-string v4, "***********************************************************************"

    const/16 v9, 0xc

    const/4 v10, 0x3

    const/4 v15, 0x0

    const/4 v3, 0x2

    sparse-switch v14, :sswitch_data_137e

    :try_start_1a
    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    move-object/from16 v1, p0

    move v2, v14

    invoke-direct/range {v1 .. v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Q1(IIILjava/lang/Object;Landroid/os/Bundle;)V

    goto/16 :goto_137c

    :catch_2c
    move-exception v0

    move-object v1, v0

    goto/16 :goto_1368

    :sswitch_30
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "\u2606 maureen : \uc6d0\ud130\uce58 \ubaa8\ub4dc, \uad8c\ud55c \ud655\uc778"

    invoke-virtual {v1, v3, v2}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "power"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ls5/j;->d(Landroid/content/Context;)Z

    move-result v1
    :try_end_4d
    .catch Ljava/lang/NullPointerException; {:try_start_1a .. :try_end_4d} :catch_2c

    const/16 v2, 0x7c

    const-string v4, "\u2606 maureen : ***** \uc6d0\ud130\uce58 \ubaa8\ub4dc execute fail *****"

    if-nez v1, :cond_83

    :try_start_53
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->j1()Lcom/lge/media/lgxboom/MainActivity;

    move-result-object v1

    if-eqz v1, :cond_66

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    const/16 v5, 0xd0

    invoke-virtual {v1, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    sget-object v5, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    invoke-virtual {v5, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_66
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Lj6/a;->a(ILjava/lang/String;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    new-array v3, v13, [B

    aput-byte v13, v3, v12

    invoke-virtual {v7, v1, v2, v13, v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    sget-object v1, Lj7/a$c;->ONE_TOUCH_FAIL_MEDIA_PERMISSION:Lj7/a$c;

    sget-object v2, Lj7/a$b;->ONE_TOUCH_FAIL_MEDIA_PERMISSION:Lj7/a$b;

    :goto_7e
    invoke-static {v1, v2}, Lj7/a;->t(Lj7/a$c;Lj7/a$b;)V

    goto/16 :goto_137c

    :cond_83
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/lge/media/lgxboom/onetouchmode/d;->R1(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_b9

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->j1()Lcom/lge/media/lgxboom/MainActivity;

    move-result-object v1

    if-eqz v1, :cond_a0

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    const/16 v5, 0xd1

    invoke-virtual {v1, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    sget-object v5, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    invoke-virtual {v5, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_a0
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Lj6/a;->a(ILjava/lang/String;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    new-array v3, v13, [B

    aput-byte v13, v3, v12

    invoke-virtual {v7, v1, v2, v13, v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    sget-object v1, Lj7/a$c;->ONE_TOUCH_FAIL_BATTERY_PERMISSION:Lj7/a$c;

    sget-object v2, Lj7/a$b;->ONE_TOUCH_FAIL_BATTERY_PERMISSION:Lj7/a$b;

    goto :goto_7e

    :cond_b9
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "\u2606 maureen : \uc6d0\ud130\uce58 \ubaa8\ub4dc, \uc11c\ube44\uc2a4 \uc900\ube44"

    invoke-virtual {v1, v3, v2}, Lj6/a;->a(ILjava/lang/String;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-nez v1, :cond_e7

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Z()V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->y:Lyb/a;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v5, v6, v2}, Lub/l;->timer(JLjava/util/concurrent/TimeUnit;)Lub/l;

    move-result-object v2

    invoke-static {}, Lxb/a;->a()Lub/t;

    move-result-object v3

    invoke-virtual {v2, v3}, Lub/l;->observeOn(Lub/t;)Lub/l;

    move-result-object v2

    new-instance v3, La6/e;

    invoke-direct {v3, v7}, La6/e;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    invoke-virtual {v2, v3}, Lub/l;->subscribe(Lac/f;)Lyb/b;

    move-result-object v2

    invoke-virtual {v1, v2}, Lyb/a;->c(Lyb/b;)Z

    goto/16 :goto_137c

    :cond_e7
    invoke-direct/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->r2()V

    goto/16 :goto_137c

    :sswitch_ec
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->hd(Z)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->X9(I)V

    iget v1, v8, Landroid/os/Message;->arg1:I

    const/16 v2, 0x1ee

    if-ne v1, v2, :cond_103

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget v2, v8, Landroid/os/Message;->arg2:I

    invoke-virtual {v1, v2}, Lk6/a;->S9(I)V

    :cond_103
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    :goto_10f
    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Q1(IIILjava/lang/Object;Landroid/os/Bundle;)V

    goto/16 :goto_137c

    :sswitch_116
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->hd(Z)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->X9(I)V

    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto :goto_10f

    :sswitch_12d
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "position : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Landroid/os/Message;->arg1:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Lj6/a;->c(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "total : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v12, v2}, Lj6/a;->c(ILjava/lang/String;)V

    iget v1, v8, Landroid/os/Message;->arg1:I

    int-to-float v1, v1

    iget v2, v8, Landroid/os/Message;->arg2:I

    int-to-float v3, v2

    div-float/2addr v1, v3

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3, v2}, Lk6/a;->W9(I)V

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2, v1}, Lk6/a;->X9(I)V

    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto :goto_10f

    :sswitch_183
    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->n0:Lf6/c;

    sput-boolean v12, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->q0:Z

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    if-eqz v1, :cond_190

    invoke-virtual {v1}, Lg6/b;->d()V

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    :cond_190
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    if-eqz v1, :cond_199

    invoke-virtual {v1}, Lg6/a;->d()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    :cond_199
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_247

    sget-object v2, Lja/i$a;->BT_TRANSFER_FAILED:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_1f9

    sget-object v1, Lr8/d;->a:Lr8/d;

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2
    :try_end_1ac
    .catch Ljava/lang/NullPointerException; {:try_start_53 .. :try_end_1ac} :catch_2c

    const-string v3, "send_fail"

    if-eqz v2, :cond_1b9

    :try_start_1b0
    invoke-virtual {v1, v3}, Lr8/d;->i(Ljava/lang/String;)Lr8/e;

    move-result-object v2

    :goto_1b4
    invoke-virtual {v1, v7, v2}, Lr8/d;->a(Landroid/content/Context;Lr8/e;)V

    goto/16 :goto_25a

    :cond_1b9
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lr8/d;->m(Landroid/content/Context;)V

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2

    if-eqz v2, :cond_25a

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2

    sget-object v4, Leb/c;->a:Leb/c;

    sget-object v5, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v5}, Lk6/a;->y0()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Leb/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lr8/c;->e(Ljava/lang/String;)V

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2

    sget-object v4, Leb/b;->a:Leb/b;

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4, v5}, Leb/b;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lr8/c;->d(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lr8/d;->i(Ljava/lang/String;)Lr8/e;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Lr8/d;->a(Landroid/content/Context;Lr8/e;)V

    invoke-static {}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B0()Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    move-result-object v1

    :goto_1f5
    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->G2()V

    goto :goto_25a

    :cond_1f9
    sget-object v1, Lr8/d;->a:Lr8/d;

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2
    :try_end_1ff
    .catch Ljava/lang/NullPointerException; {:try_start_1b0 .. :try_end_1ff} :catch_2c

    const-string v3, "disconnect"

    if-eqz v2, :cond_208

    :try_start_203
    invoke-virtual {v1, v3}, Lr8/d;->i(Ljava/lang/String;)Lr8/e;

    move-result-object v2

    goto :goto_1b4

    :cond_208
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lr8/d;->m(Landroid/content/Context;)V

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2

    if-eqz v2, :cond_25a

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2

    sget-object v4, Leb/c;->a:Leb/c;

    invoke-static {}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B0()Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    move-result-object v5

    invoke-virtual {v5}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C0()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Leb/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lr8/c;->e(Ljava/lang/String;)V

    invoke-virtual {v1}, Lr8/d;->b()Lr8/c;

    move-result-object v2

    sget-object v4, Leb/b;->a:Leb/b;

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4, v5}, Leb/b;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lr8/c;->d(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lr8/d;->i(Ljava/lang/String;)Lr8/e;

    move-result-object v2

    invoke-virtual {v1, v7, v2}, Lr8/d;->a(Landroid/content/Context;Lr8/e;)V

    invoke-static {}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B0()Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    move-result-object v1

    goto :goto_1f5

    :cond_247
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    if-eqz v1, :cond_25a

    invoke-virtual {v1}, Lk6/d;->i()Lk6/d$a;

    move-result-object v1

    sget-object v2, Lk6/d$a;->OPP_FAILED_NOT_SUPPORT_FORMAT:Lk6/d$a;

    if-eq v1, v2, :cond_25a

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    sget-object v2, Lk6/d$a;->OPP_FAILED:Lk6/d$a;

    invoke-virtual {v1, v2}, Lk6/d;->n(Lk6/d$a;)V

    :cond_25a
    :goto_25a
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    :goto_264
    invoke-direct {v7, v1, v2, v3, v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->P1(IIILandroid/os/Bundle;)V

    goto/16 :goto_137c

    :sswitch_269
    sput-boolean v12, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->q0:Z

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->n0:Lf6/c;

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_2cc

    invoke-virtual {v1}, Lja/i;->g()I

    move-result v2

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v5, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v5}, Lja/i;->a()I

    move-result v5

    invoke-virtual {v4, v5}, Lk6/a;->g1(I)Lja/c;

    move-result-object v4

    iget-object v4, v4, Lja/c;->x:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Lja/i;->q(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v2

    add-int/2addr v2, v13

    invoke-virtual {v1, v2}, Lja/i;->j(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v1

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->h1()I

    move-result v2

    if-ne v1, v2, :cond_2a8

    invoke-virtual {v7, v9, v3, v10}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->S(III)V

    goto/16 :goto_330

    :cond_2a8
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    iget-object v2, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lf6/x;

    invoke-virtual {v1, v2}, Lja/i;->o(Lf6/x;)V

    new-array v1, v10, [B

    aput-byte v3, v1, v12

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v4}, Lja/i;->a()I

    move-result v4

    invoke-virtual {v2, v4}, Lk6/a;->g1(I)Lja/c;

    move-result-object v2

    iget v2, v2, Lja/c;->a:I

    int-to-byte v2, v2

    aput-byte v2, v1, v13

    aput-byte v12, v1, v3

    invoke-virtual {v7, v9, v3, v10, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto :goto_330

    :cond_2cc
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    if-eqz v1, :cond_330

    invoke-virtual {v1}, Lk6/d;->c()I

    move-result v2

    invoke-virtual {v1, v2}, Lk6/d;->e(I)Lk6/e;

    move-result-object v1

    if-eqz v1, :cond_330

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v1}, Lk6/d;->j()I

    move-result v2

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v4}, Lk6/d;->c()I

    move-result v5

    invoke-virtual {v4, v5}, Lk6/d;->e(I)Lk6/e;

    move-result-object v4

    iget v4, v4, Lk6/e;->b:I

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Lk6/d;->o(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v1}, Lk6/d;->c()I

    move-result v2

    add-int/2addr v2, v13

    invoke-virtual {v1, v2}, Lk6/d;->l(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v1}, Lk6/d;->c()I

    move-result v1

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v2}, Lk6/d;->g()I

    move-result v2

    const/16 v4, 0xe

    if-ne v1, v2, :cond_30e

    invoke-virtual {v7, v4, v13}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    goto :goto_330

    :cond_30e
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    iget-object v2, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lf6/x;

    invoke-virtual {v1, v2}, Lk6/d;->m(Lf6/x;)V

    new-array v1, v10, [B

    aput-byte v12, v1, v12

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v2}, Lk6/d;->g()I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v13

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v2}, Lk6/d;->c()I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v1, v3

    invoke-virtual {v7, v4, v12, v10, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    :cond_330
    :goto_330
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_33e
    sput-boolean v13, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->q0:Z

    :sswitch_340
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    if-eqz v1, :cond_3b5

    invoke-virtual {v1}, Lja/i;->g()I

    move-result v1

    iget v4, v8, Landroid/os/Message;->arg1:I

    add-int/2addr v1, v4

    int-to-double v4, v1

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->f1()I

    move-result v1

    int-to-double v9, v1

    div-double/2addr v4, v9

    mul-double/2addr v4, v2

    double-to-int v1, v4

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v2, v1}, Lja/i;->k(I)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "update opp transfer totalDownloadSize : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v4}, Lja/i;->g()I

    move-result v4

    iget v5, v8, Landroid/os/Message;->arg1:I

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v12, v3}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "update opp transfer target : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v4}, Lk6/a;->f1()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v12, v3}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "update opp transfer progress : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3b1
    invoke-virtual {v2, v12, v1}, Lj6/a;->a(ILjava/lang/String;)V

    goto :goto_422

    :cond_3b5
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    if-eqz v1, :cond_422

    invoke-virtual {v1}, Lk6/d;->j()I

    move-result v1

    iget v4, v8, Landroid/os/Message;->arg1:I

    add-int/2addr v1, v4

    int-to-double v4, v1

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v1}, Lk6/d;->h()I

    move-result v1

    int-to-double v9, v1

    div-double/2addr v4, v9

    mul-double/2addr v4, v2

    double-to-int v1, v4

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v2, v1}, Lk6/d;->k(I)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "send file opp transfer totalDownloadSize : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v4}, Lk6/d;->j()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v12, v3}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "send file transfer target : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v4}, Lk6/d;->h()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v12, v3}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "send file transfer progress : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3b1

    :cond_422
    :goto_422
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_42e
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_453

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    if-eqz v1, :cond_453

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    if-eqz v1, :cond_43f

    invoke-virtual {v1}, Lg6/a;->d()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    :cond_43f
    new-instance v1, Lg6/a;

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v2, v12}, Lk6/d;->e(I)Lk6/e;

    move-result-object v2

    iget-object v2, v2, Lk6/e;->a:Ljava/lang/String;

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    invoke-direct {v1, v2, v3}, Lg6/a;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_453
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_461
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_486

    invoke-virtual {v1, v9}, Lk6/a;->X4(I)Z

    move-result v1

    if-eqz v1, :cond_486

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->W0()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->x7()Z

    move-result v1

    if-eqz v1, :cond_47a

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p1()V

    goto :goto_47d

    :cond_47a
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->f0()V

    :goto_47d
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->x7()Z

    move-result v1

    invoke-virtual {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->V1(Z)V

    :cond_486
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_494
    sget v1, Lcom/lge/media/lgxboom/R$string;->good_night_mode_off_by_mood_lighting:I

    invoke-virtual {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->i2(I)V

    goto/16 :goto_137c

    :sswitch_49b
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    if-nez v1, :cond_4a8

    new-instance v1, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-direct {v1, v7, v7, v2}, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;-><init>(Landroid/content/Context;Lcom/lge/media/lgxboom/home/speakerimage/CdnClientServiceListener;Landroid/content/SharedPreferences;)V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    :cond_4a8
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->l0:Lg6/l;

    invoke-virtual {v1}, Lg6/l;->N()Z

    move-result v1

    if-nez v1, :cond_4bb

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v2}, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;->createModelImageInfo(Lk6/a;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$u;->READY:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$u;

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->N:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$u;

    :cond_4bb
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_4c9
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_4d6

    invoke-virtual {v1}, Lk6/a;->f8()Z

    move-result v1

    if-eqz v1, :cond_4d6

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->W0()V

    :cond_4d6
    :sswitch_4d6
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_4f0

    invoke-virtual {v1}, Lk6/a;->u7()Z

    move-result v1

    if-eqz v1, :cond_4e4

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p1()V

    goto :goto_4e7

    :cond_4e4
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->f0()V

    :goto_4e7
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->u7()Z

    move-result v1

    invoke-virtual {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->V1(Z)V

    :cond_4f0
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_4fe
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_137c

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v2, :cond_137c

    invoke-virtual {v1}, Lk6/a;->v0()I

    move-result v1

    if-ne v1, v10, :cond_51e

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->x0()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->w0()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->N1(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_52c

    :cond_51e
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->v0()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_52c

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->M1()V

    :cond_52c
    :goto_52c
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v2()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->M8(I)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->E()V

    goto/16 :goto_137c

    :sswitch_53b
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_5a6

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v1, :cond_5a6

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-nez v1, :cond_5a6

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->A1()Z

    move-result v1

    if-nez v1, :cond_5a6

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_581

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x30

    if-eq v1, v2, :cond_581

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_581

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x41

    if-eq v1, v2, :cond_581

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_5a6

    :cond_581
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->x1()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_593

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->v8()Z

    move-result v1

    if-eqz v1, :cond_5a1

    goto :goto_59b

    :cond_593
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->B7()Z

    move-result v1

    if-eqz v1, :cond_5a1

    :goto_59b
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v13}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    goto :goto_5a6

    :cond_5a1
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :cond_5a6
    :goto_5a6
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_5b4
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_6de

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v1, :cond_6de

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->z1()Z

    move-result v1

    if-eqz v1, :cond_6de

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->B7()Z

    move-result v1

    if-eqz v1, :cond_6bd

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    if-eqz v1, :cond_669

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->q3()I

    move-result v2

    invoke-virtual {v1, v2}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v1

    if-eqz v1, :cond_65d

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget-wide v1, v1, Lc7/s;->q:J

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->q3()I

    move-result v4

    invoke-virtual {v3, v4}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v3

    iget-wide v3, v3, Lc7/s;->q:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_669

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget-object v1, v1, Lc7/s;->p:Ljava/lang/String;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->q3()I

    move-result v3

    invoke-virtual {v2, v3}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v2

    iget-object v2, v2, Lc7/s;->p:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_669

    iget v1, v8, Landroid/os/Message;->arg1:I

    if-eq v1, v13, :cond_669

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget-wide v1, v1, Lc7/s;->q:J

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->q3()I

    move-result v4

    invoke-virtual {v3, v4}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v3

    iget-wide v3, v3, Lc7/s;->q:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_65d

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget-object v1, v1, Lc7/s;->p:Ljava/lang/String;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->q3()I

    move-result v3

    invoke-virtual {v2, v3}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v2

    iget-object v2, v2, Lc7/s;->p:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65d

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget v1, v1, Lc7/s;->r:I

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->q3()I

    move-result v3

    invoke-virtual {v2, v3}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v2

    iget v2, v2, Lc7/s;->r:I

    if-eq v1, v2, :cond_65d

    goto :goto_669

    :cond_65d
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-nez v1, :cond_6b7

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->O1()V

    goto :goto_6b7

    :cond_669
    :goto_669
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lk6/a;->Qb(J)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->q3()I

    move-result v2

    invoke-virtual {v1, v2}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v1

    if-eqz v1, :cond_6a7

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->q3()I

    move-result v2

    invoke-virtual {v1, v2}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v1

    iget-object v1, v1, Lc7/s;->p:Ljava/lang/String;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6a7

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->O1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->q3()I

    move-result v2

    invoke-virtual {v1, v2}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v2

    invoke-virtual {v1, v2}, Lk6/a;->Pb(Lc7/s;)V

    goto :goto_6b7

    :cond_6a7
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v15}, Lk6/a;->Pb(Lc7/s;)V

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-eqz v1, :cond_6b7

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->K1()V

    :cond_6b7
    :goto_6b7
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v13}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    goto :goto_6de

    :cond_6bd
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->Q7()Z

    move-result v1

    if-eqz v1, :cond_6d0

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->V1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    :goto_6cc
    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    goto :goto_6de

    :cond_6d0
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-eqz v1, :cond_6db

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->K1()V

    :cond_6db
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    goto :goto_6cc

    :cond_6de
    :goto_6de
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_6ec
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_137c

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v1, :cond_137c

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->z1()Z

    move-result v1

    if-eqz v1, :cond_137c

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->B7()Z

    move-result v1

    if-eqz v1, :cond_753

    :goto_702
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->s3()I

    move-result v1

    if-ge v12, v1, :cond_749

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget-wide v1, v1, Lc7/s;->q:J

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3, v12}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v3

    iget-wide v3, v3, Lc7/s;->q:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_747

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget-object v1, v1, Lc7/s;->p:Ljava/lang/String;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2, v12}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v2

    iget-object v2, v2, Lc7/s;->p:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_747

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->o3()Lc7/s;

    move-result-object v1

    iget v1, v1, Lc7/s;->r:I

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2, v12}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v2

    iget v2, v2, Lc7/s;->r:I

    if-ne v1, v2, :cond_747

    goto :goto_753

    :cond_747
    add-int/2addr v12, v13

    goto :goto_702

    :cond_749
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->V1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v15}, Lk6/a;->Pb(Lc7/s;)V

    :cond_753
    :goto_753
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_761
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_137c

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_137c

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    if-eqz v1, :cond_772

    invoke-virtual {v1}, Lg6/b;->d()V

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    :cond_772
    iget v1, v8, Landroid/os/Message;->arg1:I

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v4}, Lja/i;->a()I

    move-result v4

    invoke-virtual {v2, v4}, Lk6/a;->g1(I)Lja/c;

    move-result-object v2

    iget v2, v2, Lja/c;->a:I

    if-ne v1, v2, :cond_7c2

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->g()I

    move-result v2

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v5, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v5}, Lja/i;->a()I

    move-result v5

    invoke-virtual {v4, v5}, Lk6/a;->g1(I)Lja/c;

    move-result-object v4

    iget-object v4, v4, Lja/c;->x:Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Lja/i;->q(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v2

    add-int/2addr v2, v13

    invoke-virtual {v1, v2}, Lja/i;->j(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v1

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->h1()I

    move-result v2

    if-ne v1, v2, :cond_7bd

    invoke-virtual {v7, v9, v3, v10}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->S(III)V

    goto/16 :goto_137c

    :cond_7bd
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O1()V

    goto/16 :goto_137c

    :cond_7c2
    const/16 v1, 0xcb

    invoke-direct {v7, v1, v12, v12, v15}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->P1(IIILandroid/os/Bundle;)V

    goto/16 :goto_137c

    :sswitch_7c9
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_817

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v2, :cond_817

    iget v3, v8, Landroid/os/Message;->arg1:I

    invoke-virtual {v2}, Lja/i;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lk6/a;->g1(I)Lja/c;

    move-result-object v1

    iget v1, v1, Lja/c;->a:I

    if-ne v3, v1, :cond_817

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v1

    if-nez v1, :cond_7f4

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J()Z

    move-result v1

    if-eqz v1, :cond_7f4

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->T()Z

    :cond_7f4
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    if-eqz v1, :cond_7fd

    invoke-virtual {v1}, Lg6/b;->d()V

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    :cond_7fd
    new-instance v1, Lg6/b;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v3, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v3}, Lja/i;->a()I

    move-result v3

    invoke-virtual {v2, v3}, Lk6/a;->g1(I)Lja/c;

    move-result-object v2

    iget-object v2, v2, Lja/c;->z:Ljava/lang/String;

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    invoke-direct {v1, v2, v3}, Lg6/b;-><init>(Ljava/lang/String;Landroid/os/Handler;)V

    sput-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_817
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_825
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_836

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    if-eqz v1, :cond_836

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    if-eqz v1, :cond_836

    invoke-virtual {v1}, Lg6/a;->d()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    :cond_836
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_844
    iget v1, v8, Landroid/os/Message;->arg1:I

    if-ne v1, v3, :cond_856

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0:Lja/a;

    if-eqz v1, :cond_856

    invoke-virtual {v1, v12}, Lja/a;->h(Z)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0:Lja/a;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0:Lja/a;

    :cond_856
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_862
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_8a6

    iget v1, v8, Landroid/os/Message;->arg1:I

    if-ne v1, v3, :cond_8a6

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    const-string v2, "flash_sync_enable"

    invoke-interface {v1, v2, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_8a6

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->E:Landroid/hardware/camera2/CameraManager;

    if-eqz v1, :cond_8a6

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p1()V

    iget v1, v8, Landroid/os/Message;->arg2:I

    if-ne v1, v13, :cond_89f

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->K:Ljava/util/Timer;

    if-eqz v1, :cond_888

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->K:Ljava/util/Timer;

    :cond_888
    invoke-direct {v7, v13}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->F2(Z)V

    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->K:Ljava/util/Timer;

    new-instance v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$q;

    invoke-direct {v1, v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$q;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->K:Ljava/util/Timer;

    const-wide/16 v3, 0x78

    invoke-virtual {v2, v1, v3, v4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    goto :goto_8a6

    :cond_89f
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->K:Ljava/util/Timer;

    if-nez v1, :cond_8a6

    invoke-direct {v7, v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->F2(Z)V

    :cond_8a6
    :goto_8a6
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_8b4
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v12, v4}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "BTControllerService : handler, MESSAGE_BLUETOOTH_PLAYBACK_CONTROL"

    invoke-virtual {v1, v12, v2}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v12, v4}, Lj6/a;->d(ILjava/lang/String;)V

    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_8d9
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B2()V

    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_8e8
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_8f6

    sget-object v2, Lja/i$a;->UPDATED:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->k0:Lg6/d;

    invoke-virtual {v1}, Lg6/d;->r()V

    :cond_8f6
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_902
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_931

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->u6()Z

    move-result v1

    if-nez v1, :cond_927

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->s2()I

    move-result v1

    if-eq v1, v3, :cond_91f

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->s2()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_927

    :cond_91f
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->FLASHING_CANNOT_RECEIVE_COMPLETE:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    goto :goto_931

    :cond_927
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->FLASHING:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w2()V

    :cond_931
    :goto_931
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_93d
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_9f1

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v1

    invoke-virtual {v2, v1}, Lk6/a;->g1(I)Lja/c;

    move-result-object v1

    if-eqz v1, :cond_9f1

    iget v1, v8, Landroid/os/Message;->arg1:I

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v3, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v3}, Lja/i;->a()I

    move-result v3

    invoke-virtual {v2, v3}, Lk6/a;->g1(I)Lja/c;

    move-result-object v2

    iget v2, v2, Lja/c;->a:I

    if-ne v1, v2, :cond_9f1

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->a()I

    move-result v1

    if-nez v1, :cond_9e8

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->k1()Lcom/lge/media/lgxboom/playback/d;

    move-result-object v1

    if-nez v1, :cond_975

    sget-boolean v2, Lcom/lge/media/lgxboom/onetouchmode/OneTouchModeInfo;->IS_SUPPORT_ONE_TOUCH_MODE:Z

    if-eqz v2, :cond_975

    invoke-static {}, Lcom/lge/media/lgxboom/playback/d;->r()Lcom/lge/media/lgxboom/playback/d;

    move-result-object v1

    :cond_975
    if-eqz v1, :cond_980

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->J()Z

    move-result v2

    if-eqz v2, :cond_980

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->T()Z

    :cond_980
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y0()Ljava/lang/String;

    move-result-object v1

    move-object v2, v15

    :goto_987
    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->h1()I

    move-result v3

    if-ge v12, v3, :cond_9e2

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v4, v12}, Lk6/a;->g1(I)Lja/c;

    move-result-object v4

    iget-object v4, v4, Lja/c;->z:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    if-nez v3, :cond_9a9

    move-object/from16 v18, v15

    goto :goto_9af

    :cond_9a9
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v3

    :goto_9af
    new-instance v3, Lf6/m;

    const-string v21, "*/*"

    long-to-int v4, v4

    const/16 v30, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x2

    const/16 v26, 0xbe

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v16, v3

    move/from16 v17, v12

    move-object/from16 v23, v1

    move/from16 v29, v4

    invoke-direct/range {v16 .. v30}, Lf6/m;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IIIIIIZ)V

    if-nez v2, :cond_9dd

    new-instance v2, Lf6/d;

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4, v3}, Lf6/d;-><init>(Landroid/content/Context;Lf6/m;)V

    goto :goto_9e0

    :cond_9dd
    invoke-virtual {v2, v3}, Lf6/d;->a(Lf6/m;)V

    :goto_9e0
    add-int/2addr v12, v13

    goto :goto_987

    :cond_9e2
    if-eqz v2, :cond_9f1

    invoke-virtual {v7, v2, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o2(Lf6/d;Ljava/lang/String;)V

    goto :goto_9f1

    :cond_9e8
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->e()Lf6/x;

    move-result-object v1

    invoke-virtual {v1}, Lf6/x;->x()V

    :cond_9f1
    :goto_9f1
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_9fd
    iget v1, v8, Landroid/os/Message;->arg1:I

    if-eqz v1, :cond_a0a

    if-eq v1, v13, :cond_a04

    goto :goto_a0f

    :cond_a04
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->hd(Z)V

    goto :goto_a0f

    :cond_a0a
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v13}, Lk6/a;->hd(Z)V

    :goto_a0f
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_a1d
    invoke-static {}, Lcom/lge/media/lgxboom/playback/d;->Z0()V

    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_a2c
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_a4a

    invoke-virtual {v1}, Lk6/a;->l7()Z

    move-result v1

    if-nez v1, :cond_a4a

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->x1()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_a45

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->Mc(Z)V

    goto :goto_a4a

    :cond_a45
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->af(Z)V

    :cond_a4a
    :goto_a4a
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_a58
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_137c

    invoke-virtual {v1}, Lk6/a;->e1()I

    move-result v1

    if-eq v1, v3, :cond_acd

    const/4 v2, 0x4

    if-eq v1, v2, :cond_a9b

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "cdn download fail"

    invoke-virtual {v1, v12, v2}, Lj6/a;->a(ILjava/lang/String;)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_a80

    invoke-virtual {v1}, Lja/i;->d()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->i0(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->CDN_FAILED:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    :cond_a80
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    if-eqz v1, :cond_a96

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v15}, Lk6/a;->Cd(Ljava/util/Timer;)V

    :cond_a96
    :goto_a96
    invoke-virtual {v7, v9, v10}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    goto/16 :goto_b2d

    :cond_a9b
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "cdn download cancel"

    invoke-virtual {v1, v12, v2}, Lj6/a;->a(ILjava/lang/String;)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_ab6

    invoke-virtual {v1}, Lja/i;->d()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->i0(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->CDN_CANCELED:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    :cond_ab6
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    if-eqz v1, :cond_a96

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v15}, Lk6/a;->Cd(Ljava/util/Timer;)V

    goto :goto_a96

    :cond_acd
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "cdn download complete"

    invoke-virtual {v1, v12, v2}, Lj6/a;->a(ILjava/lang/String;)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->BT_TRANSFERRING:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1, v12}, Lja/i;->j(I)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1, v12}, Lja/i;->q(I)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    if-eqz v1, :cond_afd

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v15}, Lk6/a;->Cd(Ljava/util/Timer;)V

    :cond_afd
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->s2()I

    move-result v1

    if-eqz v1, :cond_b13

    if-eq v1, v13, :cond_b13

    if-eq v1, v3, :cond_b0f

    if-eq v1, v10, :cond_b13

    const/4 v2, 0x4

    if-eq v1, v2, :cond_b0f

    goto :goto_b2d

    :cond_b0f
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O1()V

    goto :goto_b2d

    :cond_b13
    new-array v1, v10, [B

    aput-byte v3, v1, v12

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    iget-object v4, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v4}, Lja/i;->a()I

    move-result v4

    invoke-virtual {v2, v4}, Lk6/a;->g1(I)Lja/c;

    move-result-object v2

    iget v2, v2, Lja/c;->a:I

    int-to-byte v2, v2

    aput-byte v2, v1, v13

    aput-byte v12, v1, v3

    invoke-virtual {v7, v9, v3, v10, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    :goto_b2d
    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_b39
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    const-string v2, ""

    invoke-interface {v1, v11, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v2, :cond_b9f

    invoke-virtual {v2}, Lk6/a;->z5()I

    move-result v2

    if-lez v2, :cond_b9f

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b1()Z

    move-result v2

    if-eqz v2, :cond_b9f

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    const-string v3, "key_software_update_notification_enable"

    invoke-interface {v2, v3, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_b9f

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->y0()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b9f

    sget v1, Lcom/lge/media/lgxboom/R$string;->update_version_now:I

    invoke-virtual {v7, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->K3()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x28

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-lez v3, :cond_b9f

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "LG"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b89

    move v12, v10

    :cond_b89
    invoke-virtual {v2, v12, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->k2(Ljava/lang/String;)V

    :cond_b9f
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_bad
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_bc5

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Z0()Z

    move-result v1

    if-eqz v1, :cond_bc0

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v13}, Lk6/a;->J9(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p2()V

    goto :goto_bc5

    :cond_bc0
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v10}, Lk6/a;->J9(I)V

    :cond_bc5
    :goto_bc5
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_bd3
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_bec

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x10

    if-ne v1, v2, :cond_bec

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->M1()I

    move-result v1

    if-nez v1, :cond_bec

    const/16 v1, 0x23

    invoke-virtual {v7, v2, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    :cond_bec
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_bfa
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_c33

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v2, :cond_c33

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x7f

    if-eq v1, v2, :cond_c1e

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x7e

    if-eq v1, v2, :cond_c1e

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x7d

    if-ne v1, v2, :cond_c33

    :cond_c1e
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-nez v1, :cond_c33

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->A1()Z

    move-result v1

    if-nez v1, :cond_c33

    iget v1, v8, Landroid/os/Message;->arg1:I

    if-ne v1, v13, :cond_c33

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :cond_c33
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_c41
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_cac

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v1, :cond_cac

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-nez v1, :cond_cac

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->A1()Z

    move-result v1

    if-nez v1, :cond_cac

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_c87

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x30

    if-eq v1, v2, :cond_c87

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_c87

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x41

    if-eq v1, v2, :cond_c87

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_cac

    :cond_c87
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->x1()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_c99

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->v8()Z

    move-result v1

    if-eqz v1, :cond_ca7

    goto :goto_ca1

    :cond_c99
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->B7()Z

    move-result v1

    if-eqz v1, :cond_ca7

    :goto_ca1
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v13}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    goto :goto_cac

    :cond_ca7
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :cond_cac
    :goto_cac
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_cba
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_d17

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v2, :cond_d17

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_cf2

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x30

    if-eq v1, v2, :cond_cf2

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_cf2

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x41

    if-eq v1, v2, :cond_cf2

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_d17

    :cond_cf2
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->x1()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_d04

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->v8()Z

    move-result v1

    if-eqz v1, :cond_d12

    goto :goto_d0c

    :cond_d04
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->B7()Z

    move-result v1

    if-eqz v1, :cond_d12

    :goto_d0c
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v13}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    goto :goto_d17

    :cond_d12
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :cond_d17
    :goto_d17
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_d25
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v12, v4}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "BTControllerService : Handler, MESSAGE_RECEIVED_CURRENT_MODE"

    invoke-virtual {v1, v12, v2}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v12, v4}, Lj6/a;->a(ILjava/lang/String;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v1, :cond_ef7

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x70

    if-eq v1, v2, :cond_eb7

    const/16 v2, -0x20

    if-eq v1, v2, :cond_eb7

    const/16 v2, 0x10

    if-eq v1, v2, :cond_e86

    const/16 v2, 0x20

    if-eq v1, v2, :cond_eb7

    const/16 v2, 0x30

    if-eq v1, v2, :cond_e86

    const/16 v2, 0x60

    if-eq v1, v2, :cond_eb7

    const/16 v2, -0x50

    if-eq v1, v2, :cond_eb7

    const/16 v2, -0x4f

    if-eq v1, v2, :cond_eb7

    const/16 v2, -0x30

    if-eq v1, v2, :cond_eb7

    const/16 v2, -0x2f

    if-eq v1, v2, :cond_eb7

    const/16 v2, 0x40

    if-eq v1, v2, :cond_e86

    const/16 v2, 0x41

    if-eq v1, v2, :cond_e55

    packed-switch v1, :pswitch_data_1434

    packed-switch v1, :pswitch_data_143e

    packed-switch v1, :pswitch_data_144a

    packed-switch v1, :pswitch_data_1456

    goto/16 :goto_ef2

    :pswitch_d84
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->z1()Z

    move-result v1

    if-nez v1, :cond_ef2

    iget-boolean v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    if-eqz v1, :cond_da2

    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    new-instance v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$m;

    invoke-direct {v1, v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$m;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    invoke-virtual {v2, v1, v5, v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    goto :goto_dc1

    :cond_da2
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d0()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->y1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->Mc(Z)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->l7()Z

    move-result v1

    if-nez v1, :cond_dbc

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->af(Z)V

    :cond_dbc
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :goto_dc1
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    :goto_dc3
    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->i1()V

    goto/16 :goto_ef2

    :pswitch_dc8
    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d0()V

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->z1()Z

    move-result v1

    if-nez v1, :cond_dd8

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->Mc(Z)V

    :cond_dd8
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->B1()Z

    move-result v1

    if-nez v1, :cond_df5

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->A1()Z

    move-result v1

    if-eqz v1, :cond_de5

    goto :goto_df5

    :cond_de5
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->y1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->h0()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    goto :goto_e4a

    :cond_df5
    :goto_df5
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->u()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_e4a

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->t()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_e4a

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Lk6/a;->W4(I)Z

    move-result v1

    if-eqz v1, :cond_e30

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->A1()Z

    move-result v1

    if-eqz v1, :cond_e18

    goto :goto_e30

    :cond_e18
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->u()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lge/media/lgxboom/playback/d;->K0(Ljava/util/List;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->t()I

    move-result v1

    invoke-static {v1}, Lcom/lge/media/lgxboom/playback/d;->A0(I)V

    const-wide/16 v1, 0x0

    invoke-static {v1, v2}, Lcom/lge/media/lgxboom/playback/d;->y0(J)V

    goto :goto_e4a

    :cond_e30
    :goto_e30
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/d;->u()Ljava/util/List;

    move-result-object v2

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/playback/d;->t()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/lge/media/lgxboom/playback/d;->Z(Ljava/util/List;I)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/lge/media/lgxboom/playback/d;->I0(I)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v15}, Lcom/lge/media/lgxboom/playback/d;->J0(Ljava/util/List;)V

    :cond_e4a
    :goto_e4a
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-static {}, Lcom/lge/media/lgxboom/playback/d;->n()Lu8/b;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lge/media/lgxboom/playback/d;->j1(Lu8/b;)V

    goto/16 :goto_ef2

    :cond_e55
    iget-boolean v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    if-eqz v1, :cond_e6d

    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    new-instance v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$o;

    invoke-direct {v1, v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$o;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    invoke-virtual {v2, v1, v5, v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    goto :goto_e82

    :cond_e6d
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d0()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->y1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->l7()Z

    move-result v1

    if-nez v1, :cond_e82

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->Mc(Z)V

    :cond_e82
    :goto_e82
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    goto/16 :goto_dc3

    :cond_e86
    :pswitch_e86
    iget-boolean v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    if-eqz v1, :cond_e9e

    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    new-instance v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$n;

    invoke-direct {v1, v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$n;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    invoke-virtual {v2, v1, v5, v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    goto :goto_eb3

    :cond_e9e
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d0()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->y1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->l7()Z

    move-result v1

    if-nez v1, :cond_eb3

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->af(Z)V

    :cond_eb3
    :goto_eb3
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    goto/16 :goto_dc3

    :cond_eb7
    :pswitch_eb7
    iget-boolean v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    if-eqz v1, :cond_ecf

    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    new-instance v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$p;

    invoke-direct {v1, v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$p;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s:Ljava/util/Timer;

    invoke-virtual {v2, v1, v5, v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    goto :goto_eee

    :cond_ecf
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d0()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->y1()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->Mc(Z)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->l7()Z

    move-result v1

    if-nez v1, :cond_ee9

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->af(Z)V

    :cond_ee9
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :goto_eee
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    goto/16 :goto_dc3

    :cond_ef2
    :goto_ef2
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v12}, Lcom/lge/media/lgxboom/playback/PlaybackService;->U1(Z)V

    :cond_ef7
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x7f

    if-eq v1, v2, :cond_f0b

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x7e

    if-ne v1, v2, :cond_f44

    :cond_f0b
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->l0:Lg6/l;

    invoke-virtual {v1}, Lg6/l;->N()Z

    move-result v1

    if-nez v1, :cond_f44

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->Z()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x32

    invoke-virtual {v7, v1, v2, v13}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->S(III)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x31

    invoke-virtual {v7, v1, v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    const/16 v2, 0x3d

    invoke-virtual {v1, v2}, Lk6/a;->X4(I)Z

    move-result v1

    if-eqz v1, :cond_f44

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/4 v2, 0x4

    const/16 v3, 0x32

    invoke-virtual {v7, v1, v3, v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->S(III)V

    :cond_f44
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, -0x7d

    if-ne v1, v2, :cond_f64

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x3b

    invoke-virtual {v7, v1, v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->y1()B

    move-result v1

    const/16 v2, 0x3c

    invoke-virtual {v7, v1, v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    :cond_f64
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v12}, Lk6/a;->Y8(Z)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-static {v1}, Ld8/a;->b(Landroid/content/SharedPreferences;)Lcom/lge/media/lgxboom/laboratory/healingtherapy/setting/HealingTherapySettingItem;

    move-result-object v1

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->y1()B

    move-result v2

    const/4 v3, 0x7

    if-eq v2, v3, :cond_f8d

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->k1()Lcom/lge/media/lgxboom/playback/d;

    move-result-object v2

    if-eqz v2, :cond_f8d

    if-eqz v1, :cond_f8d

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/laboratory/healingtherapy/setting/HealingTherapySettingItem;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_f8d

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->k1()Lcom/lge/media/lgxboom/playback/d;

    move-result-object v1

    invoke-virtual {v1, v13}, Lcom/lge/media/lgxboom/playback/d;->B0(Z)V

    :cond_f8d
    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    goto/16 :goto_10f

    :sswitch_f9b
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v4

    const-string v5, "MESSAGE_DEVICE_CONNECT_INIT_PROCESS_COMPLETE"

    invoke-virtual {v4, v3, v5}, Lj6/a;->a(ILjava/lang/String;)V

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->K3()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_fd8

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "last_devicename"

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v4}, Lk6/a;->K3()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->y0()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v11, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_fd8
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->s2()V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "audio"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    invoke-virtual {v2, v10, v12}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w:Z

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v2, :cond_101e

    invoke-virtual {v2}, Lk6/a;->F3()Lcom/lge/media/lgxboom/bluetooth/controller/a$h;

    move-result-object v2

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/a$h;->NOT_SUPPORTED:Lcom/lge/media/lgxboom/bluetooth/controller/a$h;

    if-ne v2, v3, :cond_101e

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2, v12}, Lk6/a;->oe(Z)V

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v2}, Lk6/a;->K3()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/a$g;->d(Ljava/lang/String;)Lcom/lge/media/lgxboom/bluetooth/controller/a$g;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/a$g;->e()B

    move-result v3

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/a$f;->DEFAULT:Lcom/lge/media/lgxboom/bluetooth/controller/a$f;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/a$f;->c()I

    move-result v4

    sget-object v5, Lcom/lge/media/lgxboom/bluetooth/controller/a$e;->DEFAULT:Lcom/lge/media/lgxboom/bluetooth/controller/a$e;

    invoke-virtual {v5}, Lcom/lge/media/lgxboom/bluetooth/controller/a$e;->d()B

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/lge/media/lgxboom/bluetooth/controller/a;->a(BIB)Lcom/lge/media/lgxboom/bluetooth/controller/a$h;

    move-result-object v3

    invoke-virtual {v2, v3}, Lk6/a;->kc(Lcom/lge/media/lgxboom/bluetooth/controller/a$h;)V

    :cond_101e
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B2()V

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    const/16 v3, 0x34

    invoke-virtual {v2, v3}, Lk6/a;->W4(I)Z

    move-result v2

    if-eqz v2, :cond_1034

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T0()Z

    move-result v2

    if-eqz v2, :cond_1034

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->W0()V

    :cond_1034
    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    const/16 v3, 0x45

    invoke-virtual {v2, v3}, Lk6/a;->W4(I)Z

    move-result v2

    if-eqz v2, :cond_1070

    invoke-static {v12}, Lcom/lge/media/lgxboom/playback/d;->w0(Z)V

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "seamless_play.enabled"

    invoke-interface {v2, v3, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lr0/a;->b(Landroid/content/Context;)Lr0/a;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.lge.media.musicflow.seamless.stop"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lr0/a;->d(Landroid/content/Intent;)Z

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v13}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    :goto_106c
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_107b

    :cond_1070
    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    goto :goto_106c

    :goto_107b
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->f5()I

    move-result v1

    if-eq v1, v13, :cond_109e

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "key_has_connected_history_gp"

    sget-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v3}, Lk6/a;->F3()Lcom/lge/media/lgxboom/bluetooth/controller/a$h;

    move-result-object v3

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/a$h;->ULTRA_GEAR:Lcom/lge/media/lgxboom/bluetooth/controller/a$h;

    if-ne v3, v4, :cond_1096

    goto :goto_1097

    :cond_1096
    move v13, v12

    :goto_1097
    invoke-interface {v1, v2, v13}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_109e
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    if-nez v1, :cond_10ab

    new-instance v1, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->b:Landroid/content/SharedPreferences;

    invoke-direct {v1, v7, v7, v2}, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;-><init>(Landroid/content/Context;Lcom/lge/media/lgxboom/home/speakerimage/CdnClientServiceListener;Landroid/content/SharedPreferences;)V

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    :cond_10ab
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->E7()Z

    move-result v1

    if-eqz v1, :cond_10be

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v2}, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;->createModelImageInfo(Lk6/a;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$u;->READY:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$u;

    iput-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->N:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$u;

    :cond_10be
    iput v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u:I

    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_10cc
    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w:Z

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->j0:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->A1()Z

    move-result v2

    if-eqz v2, :cond_1111

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->d1()I

    move-result v2

    sget v3, Lcom/lge/media/lgxboom/l1;->g1:I

    if-ge v2, v3, :cond_1111

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_1111

    sget-object v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->j0:Landroid/bluetooth/BluetoothAdapter;

    iget-object v3, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1111

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->j0:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v1

    if-eqz v1, :cond_1103

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->j0:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    :cond_1103
    sget-object v1, Lt8/j;->a:Lt8/j;

    invoke-virtual {v1}, Lt8/j;->z()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->k0:Lg6/d;

    iget-object v2, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->c:Ljava/lang/String;

    iget-object v3, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lg6/d;->l(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1111
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B2()V

    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_1120
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v12, v4}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    const-string v2, "BTControllerService : Handler, MESSAGE_DEVICE_DISCONNECTED"

    invoke-virtual {v1, v12, v2}, Lj6/a;->a(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v1

    invoke-virtual {v1, v12, v4}, Lj6/a;->a(ILjava/lang/String;)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    if-eqz v1, :cond_1158

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    if-eqz v1, :cond_114f

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1}, Lk6/a;->C4()Ljava/util/Timer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v15}, Lk6/a;->Cd(Ljava/util/Timer;)V

    :cond_114f
    sget-object v1, Lo8/f;->a:Lo8/f;

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->m0()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lo8/f;->m(Landroid/content/Context;)V

    :cond_1158
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->l0:Lg6/l;

    invoke-virtual {v1}, Lg6/l;->g0()V

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w2()V

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->A2()V

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u1()V

    iput-boolean v12, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w:Z

    iput-boolean v13, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->t:Z

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d0()V

    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B2()V

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->k1()Lcom/lge/media/lgxboom/playback/d;

    move-result-object v1

    if-eqz v1, :cond_117f

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->k1()Lcom/lge/media/lgxboom/playback/d;

    move-result-object v1

    invoke-virtual {v1, v12}, Lcom/lge/media/lgxboom/playback/d;->B0(Z)V

    :cond_117f
    invoke-static {}, Lcom/lge/media/lgxboom/l1;->e1()Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    move-result-object v1

    if-nez v1, :cond_118a

    sget-boolean v2, Lcom/lge/media/lgxboom/onetouchmode/OneTouchModeInfo;->IS_SUPPORT_ONE_TOUCH_MODE:Z

    if-eqz v2, :cond_118a

    move-object v1, v7

    :cond_118a
    if-eqz v1, :cond_11a9

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    if-eqz v1, :cond_11a9

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->E1()Z

    move-result v1

    if-nez v1, :cond_11a9

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J()Z

    move-result v1

    if-eqz v1, :cond_11a4

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/playback/PlaybackService;->T()Z

    goto :goto_11a9

    :cond_11a4
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->p0:Lcom/lge/media/lgxboom/playback/PlaybackService;

    invoke-virtual {v1, v3}, Lcom/lge/media/lgxboom/playback/PlaybackService;->J1(I)V

    :cond_11a9
    :goto_11a9
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    if-eqz v1, :cond_11ef

    invoke-virtual {v1}, Lja/i;->f()Lja/i$a;

    move-result-object v1

    sget-object v2, Lja/i$a;->UPDATED:Lja/i$a;

    if-eq v1, v2, :cond_11d0

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->f()Lja/i$a;

    move-result-object v1

    sget-object v2, Lja/i$a;->FLASHING_CANNOT_RECEIVE_COMPLETE:Lja/i$a;

    if-eq v1, v2, :cond_11d0

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->f()Lja/i$a;

    move-result-object v1

    sget-object v2, Lja/i$a;->FLASHING_AND_UPDATED:Lja/i$a;

    if-eq v1, v2, :cond_11d0

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->BT_TRANSFER_FAILED:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    :cond_11d0
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    if-eqz v1, :cond_11d9

    invoke-virtual {v1}, Lg6/b;->d()V

    sput-object v15, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->w0:Lg6/b;

    :cond_11d9
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1, v13}, Lja/i;->m(Z)V

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    invoke-virtual {v1}, Lja/i;->f()Lja/i$a;

    move-result-object v1

    sget-object v2, Lja/i$a;->FLASHING_CANNOT_RECEIVE_COMPLETE:Lja/i$a;

    if-ne v1, v2, :cond_11ef

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->C:Lja/i;

    sget-object v2, Lja/i$a;->FLASHING_AND_UPDATED:Lja/i$a;

    invoke-virtual {v1, v2}, Lja/i;->p(Lja/i$a;)V

    :cond_11ef
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    if-eqz v1, :cond_120d

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    if-eqz v1, :cond_11fc

    invoke-virtual {v1}, Lg6/a;->d()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->D:Lg6/a;

    :cond_11fc
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    invoke-virtual {v1}, Lk6/d;->i()Lk6/d$a;

    move-result-object v1

    sget-object v2, Lk6/d$a;->COMPLETE:Lk6/d$a;

    if-eq v1, v2, :cond_120d

    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->B:Lk6/d;

    sget-object v2, Lk6/d$a;->OPP_FAILED:Lk6/d$a;

    invoke-virtual {v1, v2}, Lk6/d;->n(Lk6/d$a;)V

    :cond_120d
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    if-eqz v1, :cond_1216

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;->release()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->O:Lcom/lge/media/lgxboom/home/speakerimage/CdnClientManager;

    :cond_1216
    iget-object v1, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Q:Lz7/k;

    if-eqz v1, :cond_121f

    invoke-virtual {v1}, Lz7/k;->w()V

    iput-object v15, v7, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Q:Lz7/k;

    :cond_121f
    invoke-virtual/range {p0 .. p0}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->y2()V

    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4

    goto/16 :goto_264

    :sswitch_122e
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v3, "connect_device_name"

    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "connect_device_addr"

    invoke-virtual {v3, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1334

    if-eqz v1, :cond_1334

    new-instance v3, Lk6/a;

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->k0:Lg6/d;

    invoke-virtual {v4}, Lg6/d;->p()Landroid/bluetooth/BluetoothDevice;

    move-result-object v4

    invoke-direct {v3, v4}, Lk6/a;-><init>(Landroid/bluetooth/BluetoothDevice;)V

    sput-object v3, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_125f

    invoke-virtual {v7, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->d1(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1264

    :cond_125f
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    invoke-virtual {v1, v13}, Lk6/a;->ye(I)V

    :cond_1264
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lge/media/lgxboom/R$array;->ledpattern_list:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/lge/media/lgxboom/R$array;->ledpattern_indexlist:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    array-length v3, v1

    array-length v4, v2

    if-ne v3, v4, :cond_1298

    move v3, v12

    :goto_1285
    array-length v4, v1

    if-ge v3, v4, :cond_1298

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    new-instance v5, Lz6/c;

    aget-object v6, v1, v3

    aget v9, v2, v3

    invoke-direct {v5, v6, v9}, Lz6/c;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v4, v5}, Lk6/a;->k(Lz6/c;)V

    add-int/2addr v3, v13

    goto :goto_1285

    :cond_1298
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lge/media/lgxboom/R$array;->dj_effect_name_list:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/lge/media/lgxboom/R$array;->dj_effect_index_list:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    array-length v3, v1

    array-length v4, v2

    if-ne v3, v4, :cond_12cc

    move v3, v12

    :goto_12b9
    array-length v4, v1

    if-ge v3, v4, :cond_12cc

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    new-instance v5, Ln6/j;

    aget-object v6, v1, v3

    aget v9, v2, v3

    invoke-direct {v5, v6, v9}, Ln6/j;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v4, v5}, Lk6/a;->e(Ln6/j;)V

    add-int/2addr v3, v13

    goto :goto_12b9

    :cond_12cc
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lge/media/lgxboom/R$array;->dj_pro_mode_name_list:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/lge/media/lgxboom/R$array;->dj_pro_mode_index_list:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    array-length v3, v1

    array-length v4, v2

    if-ne v3, v4, :cond_1300

    move v3, v12

    :goto_12ed
    array-length v4, v1

    if-ge v3, v4, :cond_1300

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    new-instance v5, Ln6/j;

    aget-object v6, v1, v3

    aget v9, v2, v3

    invoke-direct {v5, v6, v9}, Ln6/j;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v4, v5}, Lk6/a;->g(Ln6/j;)V

    add-int/2addr v3, v13

    goto :goto_12ed

    :cond_1300
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/lge/media/lgxboom/R$array;->vocal_effects_list:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/lge/media/lgxboom/R$array;->vocal_effects_indexlist:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    array-length v3, v1

    array-length v4, v2

    if-ne v3, v4, :cond_1334

    move v3, v12

    :goto_1321
    array-length v4, v1

    if-ge v3, v4, :cond_1334

    sget-object v4, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->o0:Lk6/a;

    new-instance v5, Ly6/e;

    aget-object v6, v1, v3

    aget v9, v2, v3

    invoke-direct {v5, v6, v9}, Ly6/e;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v4, v5}, Lk6/a;->D(Ly6/e;)V

    add-int/2addr v3, v13

    goto :goto_1321

    :cond_1334
    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->l0:Lg6/l;

    invoke-virtual {v1}, Lg6/l;->B()V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->l0:Lg6/l;

    invoke-virtual {v1, v13}, Lg6/l;->e0(Z)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->l0:Lg6/l;

    invoke-virtual {v1}, Lg6/l;->u()Ljava/util/Timer;

    move-result-object v1

    if-nez v1, :cond_1357

    const/16 v1, 0x15

    invoke-virtual {v7, v12, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->R(II)V

    sget-object v1, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->u0:Landroid/os/Handler;

    new-instance v2, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$l;

    invoke-direct {v2, v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService$l;-><init>(Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;)V

    const-wide/16 v3, 0x32

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1357
    const-wide/16 v1, 0x0

    invoke-virtual {v7, v1, v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->U(J)V

    iget v1, v8, Landroid/os/Message;->what:I

    iget v2, v8, Landroid/os/Message;->arg1:I

    iget v3, v8, Landroid/os/Message;->arg2:I

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v4
    :try_end_1366
    .catch Ljava/lang/NullPointerException; {:try_start_203 .. :try_end_1366} :catch_2c

    goto/16 :goto_264

    :goto_1368
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    iget v2, v8, Landroid/os/Message;->what:I

    iget v3, v8, Landroid/os/Message;->arg1:I

    iget v4, v8, Landroid/os/Message;->arg2:I

    iget-object v5, v8, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v6

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->Q1(IIILjava/lang/Object;Landroid/os/Bundle;)V

    :cond_137c
    :goto_137c
    :sswitch_137c
    return-void

    nop

    :sswitch_data_137e
    .sparse-switch
        0x32 -> :sswitch_122e
        0x33 -> :sswitch_1120
        0x34 -> :sswitch_10cc
        0x35 -> :sswitch_f9b
        0x39 -> :sswitch_d25
        0x3b -> :sswitch_cba
        0x3c -> :sswitch_c41
        0x3d -> :sswitch_bfa
        0x3e -> :sswitch_bd3
        0x42 -> :sswitch_bad
        0x43 -> :sswitch_b39
        0x44 -> :sswitch_a58
        0x49 -> :sswitch_a2c
        0x4b -> :sswitch_a1d
        0x4c -> :sswitch_9fd
        0x4e -> :sswitch_93d
        0x4f -> :sswitch_902
        0x51 -> :sswitch_8e8
        0x53 -> :sswitch_8d9
        0x54 -> :sswitch_8b4
        0x56 -> :sswitch_862
        0x57 -> :sswitch_844
        0x5a -> :sswitch_a1d
        0x5c -> :sswitch_825
        0x5f -> :sswitch_7c9
        0x60 -> :sswitch_761
        0x62 -> :sswitch_6ec
        0x63 -> :sswitch_5b4
        0x6d -> :sswitch_53b
        0x6e -> :sswitch_4fe
        0x6f -> :sswitch_4c9
        0x70 -> :sswitch_4d6
        0x7d -> :sswitch_49b
        0x7e -> :sswitch_494
        0x8a -> :sswitch_461
        0x8b -> :sswitch_42e
        0xc8 -> :sswitch_340
        0xc9 -> :sswitch_33e
        0xca -> :sswitch_269
        0xcb -> :sswitch_183
        0xcc -> :sswitch_12d
        0xcd -> :sswitch_116
        0xce -> :sswitch_ec
        0xcf -> :sswitch_30
        0xd3 -> :sswitch_137c
    .end sparse-switch

    :pswitch_data_1434
    .packed-switch -0x7f
        :pswitch_eb7
        :pswitch_eb7
        :pswitch_eb7
    .end packed-switch

    :pswitch_data_143e
    .packed-switch -0x40
        :pswitch_eb7
        :pswitch_eb7
        :pswitch_eb7
        :pswitch_eb7
    .end packed-switch

    :pswitch_data_144a
    .packed-switch 0x7
        :pswitch_dc8
        :pswitch_d84
        :pswitch_eb7
        :pswitch_e86
    .end packed-switch

    :pswitch_data_1456
    .packed-switch 0x50
        :pswitch_eb7
        :pswitch_eb7
        :pswitch_eb7
    .end packed-switch
.end method