.method private D(I[B)V
    .registers 23

    .line 1
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v3, 0x4

    const/16 v4, 0x8

    const/16 v5, 0x9

    const/16 v6, 0xc

    const/4 v7, 0x6

    const/4 v8, 0x7

    const/16 v9, 0xa

    const/4 v10, 0x5

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v14, 0x3

    aget-byte v15, v1, v14

    if-eq v15, v14, :cond_91c

    const/16 v14, 0xb

    const/16 v2, 0x3e

    if-eq v15, v2, :cond_d2

    const/16 v1, 0x54

    const-string v2, "***********************************************************************"

    if-eq v15, v10, :cond_b1

    if-eq v15, v7, :cond_91

    packed-switch v15, :pswitch_data_96a

    goto/16 :goto_968

    :pswitch_2b
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    const-string v4, "SppServer : inputProcess(), MAJOR_TYPE_BLUETOOTH, MINOR_TYPE_STOP"

    invoke-virtual {v3, v11, v4}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput v6, v1, Landroid/os/Message;->arg1:I

    :goto_4a
    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_968

    :pswitch_51
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    const-string v4, "SppServer : inputProcess(), MAJOR_TYPE_BLUETOOTH, MINOR_TYPE_PAUSE"

    invoke-virtual {v3, v11, v4}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput v14, v1, Landroid/os/Message;->arg1:I

    goto :goto_4a

    :pswitch_71
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    const-string v4, "SppServer : inputProcess(), MAJOR_TYPE_BLUETOOTH, MINOR_TYPE_PLAY"

    invoke-virtual {v3, v11, v4}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput v9, v1, Landroid/os/Message;->arg1:I

    goto :goto_4a

    :cond_91
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    const-string v4, "SppServer : inputProcess(), MAJOR_TYPE_BLUETOOTH, MINOR_TYPE_PREVIOUS_TRACK"

    invoke-virtual {v3, v11, v4}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput v7, v1, Landroid/os/Message;->arg1:I

    goto :goto_4a

    :cond_b1
    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    const-string v4, "SppServer : inputProcess(), MAJOR_TYPE_BLUETOOTH, MINOR_TYPE_NEXT_TRACK"

    invoke-virtual {v3, v11, v4}, Lj6/a;->d(ILjava/lang/String;)V

    invoke-static {}, Lj6/a;->e()Lj6/a;

    move-result-object v3

    invoke-virtual {v3, v11, v2}, Lj6/a;->d(ILjava/lang/String;)V

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    iput v10, v1, Landroid/os/Message;->arg1:I

    goto/16 :goto_4a

    :cond_d2
    array-length v15, v1

    if-lt v15, v7, :cond_968

    aget-byte v15, v1, v3

    and-int/lit16 v15, v15, 0xff

    if-lt v15, v13, :cond_968

    aget-byte v15, v1, v10

    const-string v14, ":"

    const-string v6, "%02X"

    const-string v19, "UTF-8"

    packed-switch v15, :pswitch_data_974

    goto/16 :goto_968

    :pswitch_e8
    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    aget-byte v1, v1, v7

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0x65

    invoke-virtual {v2, v3, v1, v11}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :pswitch_f6
    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->q3()I

    move-result v2

    const/16 v3, 0x67

    invoke-virtual {v1, v3, v2, v11}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :pswitch_10a
    new-array v1, v12, [B

    fill-array-data v1, :array_986

    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->y1()B

    move-result v4

    invoke-virtual {v3, v4, v2, v12, v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto/16 :goto_968

    :pswitch_11e
    aget-byte v2, v1, v7

    if-eqz v2, :cond_148

    if-eq v2, v12, :cond_126

    goto/16 :goto_968

    :cond_126
    new-instance v2, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    move/from16 v4, p1

    invoke-direct {v2, v1, v11, v4, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v8, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lk6/a;->Lc(Ljava/lang/String;)V

    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    const/16 v2, 0x68

    goto/16 :goto_962

    :cond_148
    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    const/16 v6, 0x63

    invoke-virtual {v2, v6}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    iget-object v6, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v6

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    invoke-virtual {v6, v4}, Lk6/a;->Rb(I)V

    invoke-static {}, Lcom/lge/media/lgxboom/l1;->z1()Z

    move-result v4

    if-eqz v4, :cond_213

    aget-byte v4, v1, v8

    if-eqz v4, :cond_1a9

    if-eq v4, v13, :cond_196

    if-eq v4, v10, :cond_183

    if-eq v4, v7, :cond_16e

    goto :goto_1b3

    :cond_16e
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v13}, Lk6/a;->Mc(Z)V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v11}, Lk6/a;->Ud(Z)V

    iput v13, v2, Landroid/os/Message;->arg1:I

    goto :goto_1b3

    :cond_183
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v11}, Lk6/a;->Mc(Z)V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v13}, Lk6/a;->Ud(Z)V

    goto :goto_1b3

    :cond_196
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v13}, Lk6/a;->Mc(Z)V

    :goto_19f
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v11}, Lk6/a;->Ud(Z)V

    goto :goto_1b3

    :cond_1a9
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v11}, Lk6/a;->Mc(Z)V

    goto :goto_19f

    :goto_1b3
    aget-byte v4, v1, v5

    if-eqz v4, :cond_1e5

    if-eq v4, v13, :cond_1dc

    if-eq v4, v12, :cond_1d3

    if-eq v4, v3, :cond_1be

    goto :goto_1ee

    :cond_1be
    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    sget-object v4, Lcom/lge/media/lgxboom/playback/d$h;->ALL:Lcom/lge/media/lgxboom/playback/d$h;

    :goto_1c6
    invoke-virtual {v3, v4}, Lk6/a;->nd(Lcom/lge/media/lgxboom/playback/d$h;)V

    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3, v11}, Lk6/a;->Ed(Z)V

    goto :goto_1ee

    :cond_1d3
    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    sget-object v4, Lcom/lge/media/lgxboom/playback/d$h;->FOLDER:Lcom/lge/media/lgxboom/playback/d$h;

    goto :goto_1c6

    :cond_1dc
    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    sget-object v4, Lcom/lge/media/lgxboom/playback/d$h;->ONE:Lcom/lge/media/lgxboom/playback/d$h;

    goto :goto_1c6

    :cond_1e5
    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    sget-object v4, Lcom/lge/media/lgxboom/playback/d$h;->NONE:Lcom/lge/media/lgxboom/playback/d$h;

    goto :goto_1c6

    :goto_1ee
    aget-byte v1, v1, v9

    if-eqz v1, :cond_20a

    if-eq v1, v13, :cond_1f5

    goto :goto_213

    :cond_1f5
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v13}, Lk6/a;->Ed(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    sget-object v3, Lcom/lge/media/lgxboom/playback/d$h;->NONE:Lcom/lge/media/lgxboom/playback/d$h;

    invoke-virtual {v1, v3}, Lk6/a;->nd(Lcom/lge/media/lgxboom/playback/d$h;)V

    goto :goto_213

    :cond_20a
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v11}, Lk6/a;->Ed(Z)V

    :cond_213
    :goto_213
    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_968

    :pswitch_21a
    aget-byte v15, v1, v7

    if-eqz v15, :cond_32e

    if-eq v15, v13, :cond_222

    goto/16 :goto_968

    :cond_222
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->n0()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "unicode"

    const/16 v6, 0x14

    invoke-static {v1, v4, v6}, Ls5/q;->p(Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v1

    array-length v4, v1

    const/16 v6, 0xc

    add-int/2addr v4, v6

    new-array v6, v4, [B

    aput-byte v12, v6, v11

    aput-byte v13, v6, v13

    const/4 v8, -0x1

    aput-byte v8, v6, v12

    move v8, v11

    move v10, v8

    :goto_243
    if-ge v8, v7, :cond_2f6

    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v14, 0x30

    if-lt v12, v14, :cond_280

    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v15, 0x39

    if-gt v12, v15, :cond_280

    const/4 v12, 0x3

    add-int/lit8 v15, v8, 0x3

    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    sub-int/2addr v12, v14

    shl-int/2addr v12, v3

    int-to-byte v12, v12

    aput-byte v12, v6, v15

    goto :goto_297

    :cond_280
    const/4 v12, 0x3

    add-int/lit8 v15, v8, 0x3

    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    add-int/lit8 v12, v12, -0x37

    shl-int/2addr v12, v3

    int-to-byte v12, v12

    aput-byte v12, v6, v15

    :goto_297
    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v15, v10, 0x1

    invoke-virtual {v12, v15}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v14, :cond_2d6

    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v15}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v3, 0x39

    if-gt v12, v3, :cond_2d6

    const/4 v12, 0x3

    add-int/lit8 v17, v8, 0x3

    aget-byte v12, v6, v17

    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/String;->charAt(I)C

    move-result v3

    sub-int/2addr v3, v14

    int-to-byte v3, v3

    add-int/2addr v12, v3

    int-to-byte v3, v12

    aput-byte v3, v6, v17

    :goto_2d4
    const/4 v3, 0x3

    goto :goto_2f1

    :cond_2d6
    const/4 v3, 0x3

    add-int/lit8 v14, v8, 0x3

    aget-byte v3, v6, v14

    iget-object v12, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v12}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v12

    invoke-virtual {v12}, Lk6/a;->J3()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v15}, Ljava/lang/String;->charAt(I)C

    move-result v12

    add-int/lit8 v12, v12, -0x37

    int-to-byte v12, v12

    add-int/2addr v3, v12

    int-to-byte v3, v3

    aput-byte v3, v6, v14

    goto :goto_2d4

    :goto_2f1
    add-int/2addr v10, v3

    add-int/2addr v8, v13

    const/4 v3, 0x4

    goto/16 :goto_243

    :cond_2f6
    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    const-string v7, "shared_prefs"

    invoke-virtual {v3, v7, v11}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v7, "icon_save_key"

    invoke-interface {v3, v7, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v6, v5

    aput-byte v13, v6, v9

    array-length v3, v1

    int-to-byte v3, v3

    const/16 v5, 0xb

    aput-byte v3, v6, v5

    const/16 v3, 0xc

    :goto_311
    array-length v5, v1

    const/16 v7, 0xc

    add-int/2addr v5, v7

    if-ge v3, v5, :cond_31f

    add-int/lit8 v5, v3, -0xc

    aget-byte v5, v1, v5

    aput-byte v5, v6, v3

    add-int/2addr v3, v13

    goto :goto_311

    :cond_31f
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3}, Lk6/a;->y1()B

    move-result v3

    invoke-virtual {v1, v3, v2, v4, v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto/16 :goto_968

    :cond_32e
    aget-byte v2, v1, v8

    and-int/lit16 v2, v2, 0xff

    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3}, Lk6/a;->V()V

    move v9, v4

    move v3, v11

    :goto_33d
    if-ge v3, v2, :cond_3b2

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move v12, v9

    :goto_345
    add-int/lit8 v8, v9, 0x6

    if-ge v12, v8, :cond_366

    aget-byte v8, v1, v12

    and-int/lit16 v8, v8, 0xff

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v7, v13, [Ljava/lang/Object;

    aput-object v8, v7, v11

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v9, 0x5

    if-ge v12, v7, :cond_363

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_363
    add-int/2addr v12, v13

    const/4 v7, 0x6

    goto :goto_345

    :cond_366
    add-int/lit8 v7, v9, 0x8

    aget-byte v7, v1, v7

    and-int/lit16 v7, v7, 0xff

    new-array v12, v7, [B

    add-int/lit8 v4, v9, 0x9

    invoke-static {v1, v4, v12, v11, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v16, 0x7

    add-int/lit8 v18, v9, 0x7

    aget-byte v11, v1, v18

    if-eqz v11, :cond_38a

    if-eq v11, v13, :cond_383

    const/4 v10, 0x2

    if-eq v11, v10, :cond_38a

    const-string v4, ""

    goto :goto_393

    :cond_383
    add-int v10, v4, v7

    invoke-static {v1, v4, v10}, Ls5/q;->e([BII)Ljava/lang/String;

    move-result-object v4

    goto :goto_393

    :cond_38a
    new-instance v4, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v10

    invoke-direct {v4, v12, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    :goto_393
    iget-object v10, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v10}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v10

    new-instance v11, Lc7/f;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    aget-byte v8, v1, v8

    invoke-direct {v11, v12, v8, v4}, Lc7/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v10, v11}, Lk6/a;->s(Lc7/f;)V

    add-int/2addr v7, v5

    add-int/2addr v9, v7

    add-int/2addr v3, v13

    const/16 v4, 0x8

    const/4 v7, 0x6

    const/4 v8, 0x7

    const/4 v10, 0x5

    const/4 v11, 0x0

    const/4 v12, 0x2

    goto :goto_33d

    :cond_3b2
    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    const/16 v2, 0x64

    goto/16 :goto_962

    :pswitch_3b8
    move v3, v7

    aget-byte v4, v1, v3

    const/16 v3, 0x62

    if-eqz v4, :cond_896

    if-eq v4, v13, :cond_71e

    const/4 v7, 0x2

    if-eq v4, v7, :cond_602

    const/4 v7, 0x3

    if-eq v4, v7, :cond_43c

    const/4 v7, 0x4

    if-eq v4, v7, :cond_3e9

    const/4 v5, 0x5

    if-eq v4, v5, :cond_3cf

    goto/16 :goto_968

    :cond_3cf
    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->t3()Lc7/t;

    move-result-object v2

    if-eqz v2, :cond_968

    const/4 v2, 0x7

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :cond_3e9
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->t3()Lc7/t;

    move-result-object v1

    if-eqz v1, :cond_968

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->t3()Lc7/t;

    move-result-object v1

    iget v1, v1, Lc7/t;->b:I

    int-to-byte v1, v1

    iget-object v3, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3}, Lk6/a;->t3()Lc7/t;

    move-result-object v3

    iget v3, v3, Lc7/t;->c:I

    int-to-byte v3, v3

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->t3()Lc7/t;

    move-result-object v4

    iget v4, v4, Lc7/t;->d:I

    int-to-byte v4, v4

    const/4 v5, 0x5

    new-array v6, v5, [B

    const/4 v7, 0x0

    aput-byte v13, v6, v7

    const/4 v7, 0x4

    aput-byte v7, v6, v13

    const/4 v8, 0x2

    aput-byte v1, v6, v8

    const/4 v1, 0x3

    aput-byte v3, v6, v1

    aput-byte v4, v6, v7

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3}, Lk6/a;->y1()B

    move-result v3

    invoke-virtual {v1, v3, v2, v5, v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto/16 :goto_968

    :cond_43c
    const/4 v4, 0x7

    aget-byte v7, v1, v4

    and-int/lit16 v4, v7, 0xff

    iget-object v7, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v7

    invoke-virtual {v7}, Lk6/a;->t6()Z

    move-result v7

    if-eqz v7, :cond_5d4

    iget-object v7, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v7

    invoke-virtual {v7}, Lk6/a;->i3()I

    move-result v7

    iget-object v8, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v8}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v8

    invoke-virtual {v8}, Lk6/a;->h3()I

    move-result v8

    add-int/2addr v7, v8

    if-eq v4, v7, :cond_466

    goto/16 :goto_5d4

    :cond_466
    new-instance v2, Lc7/s;

    invoke-direct {v2}, Lc7/s;-><init>()V

    const/4 v7, 0x7

    aget-byte v8, v1, v7

    and-int/lit16 v7, v8, 0xff

    iput v7, v2, Lc7/s;->a:I

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    new-array v7, v5, [B

    const/4 v8, 0x0

    invoke-static {v1, v9, v7, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v8, 0x8

    aget-byte v10, v1, v8

    if-eqz v10, :cond_491

    if-eq v10, v13, :cond_488

    const/4 v8, 0x2

    if-eq v10, v8, :cond_491

    goto :goto_49c

    :cond_488
    add-int/lit8 v7, v5, 0xa

    invoke-static {v1, v9, v7}, Ls5/q;->e([BII)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v2, Lc7/s;->b:Ljava/lang/String;

    goto :goto_49c

    :cond_491
    new-instance v8, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v10

    invoke-direct {v8, v7, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v8, v2, Lc7/s;->b:Ljava/lang/String;

    :goto_49c
    add-int/2addr v9, v5

    const/16 v7, 0xc

    add-int/2addr v7, v5

    const/16 v8, 0xb

    add-int/2addr v5, v8

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    new-array v8, v5, [B

    const/4 v10, 0x0

    invoke-static {v1, v7, v8, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-byte v9, v1, v9

    if-eqz v9, :cond_4c0

    if-eq v9, v13, :cond_4b7

    const/4 v10, 0x2

    if-eq v9, v10, :cond_4c0

    goto :goto_4cb

    :cond_4b7
    add-int v8, v7, v5

    invoke-static {v1, v7, v8}, Ls5/q;->e([BII)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v2, Lc7/s;->c:Ljava/lang/String;

    goto :goto_4cb

    :cond_4c0
    new-instance v9, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v10

    invoke-direct {v9, v8, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v9, v2, Lc7/s;->c:Ljava/lang/String;

    :goto_4cb
    add-int/2addr v7, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v8, v7

    :goto_4d2
    const/4 v9, 0x6

    add-int/lit8 v10, v7, 0x6

    if-ge v8, v10, :cond_4f5

    aget-byte v9, v1, v8

    and-int/lit16 v9, v9, 0xff

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v13, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v9, v10, v11

    invoke-static {v6, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x5

    add-int/lit8 v10, v7, 0x5

    if-ge v8, v10, :cond_4f3

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4f3
    add-int/2addr v8, v13

    goto :goto_4d2

    :cond_4f5
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lc7/s;->p:Ljava/lang/String;

    const/4 v5, 0x0

    :goto_4fc
    const/16 v6, 0x8

    if-ge v5, v6, :cond_514

    iget-wide v8, v2, Lc7/s;->q:J

    add-int v11, v10, v5

    aget-byte v11, v1, v11

    and-int/lit16 v11, v11, 0xff

    const/4 v12, 0x7

    rsub-int/lit8 v14, v5, 0x7

    mul-int/2addr v14, v6

    shl-int v6, v11, v14

    int-to-long v11, v6

    or-long/2addr v8, v11

    iput-wide v8, v2, Lc7/s;->q:J

    add-int/2addr v5, v13

    goto :goto_4fc

    :cond_514
    add-int/lit8 v5, v7, 0xe

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    iput v5, v2, Lc7/s;->r:I

    add-int/lit8 v7, v7, 0xf

    array-length v5, v1

    sub-int/2addr v5, v7

    new-array v6, v5, [B

    const/4 v8, 0x0

    invoke-static {v1, v7, v6, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v1, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v1, v6, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v1, v2, Lc7/s;->s:Ljava/lang/String;

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->s3()I

    move-result v1

    if-lt v4, v1, :cond_547

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v2}, Lk6/a;->r(Lc7/s;)V

    goto :goto_550

    :cond_547
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v4, v2}, Lk6/a;->I8(ILc7/s;)V

    :goto_550
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->h3()I

    move-result v2

    add-int/2addr v2, v13

    invoke-virtual {v1, v2}, Lk6/a;->Lb(I)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->h3()I

    move-result v1

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->j3()I

    move-result v2

    if-ne v1, v2, :cond_968

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lk6/a;->jd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v2}, Lk6/a;->Dd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->i3()I

    move-result v1

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->j3()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->k3()I

    move-result v2

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->j3()I

    move-result v4

    sub-int/2addr v2, v4

    add-int/2addr v2, v1

    sub-int/2addr v2, v13

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Lk6/a;->K8(II)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->Ff()V

    :goto_5cb
    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v3, v13, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :cond_5d4
    :goto_5d4
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->r6()Z

    move-result v1

    if-nez v1, :cond_968

    :goto_5e0
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v13}, Lk6/a;->H9(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->W()V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v3

    invoke-virtual {v3}, Lk6/a;->y1()B

    move-result v3

    const/4 v4, 0x4

    invoke-virtual {v1, v3, v2, v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->S(III)V

    goto/16 :goto_968

    :cond_602
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->M7()Z

    move-result v4

    if-eqz v4, :cond_62b

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lk6/a;->Ia(Z)V

    const/4 v4, 0x2

    new-array v6, v4, [B

    fill-array-data v6, :array_98c

    iget-object v7, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v8

    invoke-virtual {v8}, Lk6/a;->y1()B

    move-result v8

    invoke-virtual {v7, v8, v2, v4, v6}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    :cond_62b
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->t6()Z

    move-result v4

    if-nez v4, :cond_644

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->r6()Z

    move-result v1

    if-nez v1, :cond_968

    goto :goto_5e0

    :cond_644
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v13}, Lk6/a;->jd(Z)V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->U()V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->q0()V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    const/4 v6, 0x7

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    invoke-virtual {v4, v6}, Lk6/a;->Ob(I)V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    const/16 v6, 0x8

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    invoke-virtual {v4, v6}, Lk6/a;->Mb(I)V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    aget-byte v1, v1, v5

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v4, v1}, Lk6/a;->Nb(I)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->j3()I

    move-result v1

    if-nez v1, :cond_6e8

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lk6/a;->jd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v2}, Lk6/a;->Dd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->i3()I

    move-result v1

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->j3()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2}, Lk6/a;->k3()I

    move-result v2

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->j3()I

    move-result v4

    sub-int/2addr v2, v4

    add-int/2addr v2, v1

    sub-int/2addr v2, v13

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Lk6/a;->K8(II)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->Ff()V

    const/4 v6, 0x0

    goto :goto_716

    :cond_6e8
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->i3()I

    move-result v1

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->h3()I

    move-result v4

    add-int/2addr v1, v4

    int-to-byte v1, v1

    const/4 v4, 0x3

    new-array v5, v4, [B

    const/4 v6, 0x0

    aput-byte v13, v5, v6

    aput-byte v4, v5, v13

    const/4 v7, 0x2

    aput-byte v1, v5, v7

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v7

    invoke-virtual {v7}, Lk6/a;->y1()B

    move-result v7

    invoke-virtual {v1, v7, v2, v4, v5}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    :goto_716
    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v1, v3, v13, v6}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :cond_71e
    const/4 v4, 0x7

    aget-byte v7, v1, v4

    and-int/lit16 v4, v7, 0xff

    iget-object v7, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v7

    invoke-virtual {v7}, Lk6/a;->u3()I

    move-result v7

    if-eq v4, v7, :cond_73d

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->r6()Z

    move-result v1

    if-nez v1, :cond_968

    goto/16 :goto_5e0

    :cond_73d
    iget-object v7, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v7}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Lk6/a;->H9(Z)V

    new-instance v7, Lc7/s;

    invoke-direct {v7}, Lc7/s;-><init>()V

    const/4 v10, 0x7

    aget-byte v11, v1, v10

    and-int/lit16 v10, v11, 0xff

    iput v10, v7, Lc7/s;->a:I

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    new-array v10, v5, [B

    invoke-static {v1, v9, v10, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v8, 0x8

    aget-byte v11, v1, v8

    if-eqz v11, :cond_771

    if-eq v11, v13, :cond_768

    const/4 v8, 0x2

    if-eq v11, v8, :cond_771

    goto :goto_77b

    :cond_768
    add-int/lit8 v8, v5, 0xa

    invoke-static {v1, v9, v8}, Ls5/q;->e([BII)Ljava/lang/String;

    move-result-object v8

    :goto_76e
    iput-object v8, v7, Lc7/s;->b:Ljava/lang/String;

    goto :goto_77b

    :cond_771
    new-instance v8, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v11

    invoke-direct {v8, v10, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_76e

    :goto_77b
    add-int/2addr v9, v5

    const/16 v8, 0xc

    add-int/2addr v8, v5

    const/16 v10, 0xb

    add-int/2addr v5, v10

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    new-array v10, v5, [B

    const/4 v11, 0x0

    invoke-static {v1, v8, v10, v11, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-byte v9, v1, v9

    if-eqz v9, :cond_79f

    if-eq v9, v13, :cond_796

    const/4 v11, 0x2

    if-eq v9, v11, :cond_79f

    goto :goto_7a9

    :cond_796
    add-int v9, v8, v5

    invoke-static {v1, v8, v9}, Ls5/q;->e([BII)Ljava/lang/String;

    move-result-object v9

    :goto_79c
    iput-object v9, v7, Lc7/s;->c:Ljava/lang/String;

    goto :goto_7a9

    :cond_79f
    new-instance v9, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_79c

    :goto_7a9
    add-int/2addr v8, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v9, v8

    :goto_7b0
    const/4 v10, 0x6

    add-int/lit8 v11, v8, 0x6

    if-ge v9, v11, :cond_7d3

    aget-byte v10, v1, v9

    and-int/lit16 v10, v10, 0xff

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v11, v13, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v10, v11, v12

    invoke-static {v6, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x5

    add-int/lit8 v11, v8, 0x5

    if-ge v9, v11, :cond_7d1

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7d1
    add-int/2addr v9, v13

    goto :goto_7b0

    :cond_7d3
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v7, Lc7/s;->p:Ljava/lang/String;

    const/4 v5, 0x0

    :goto_7da
    const/16 v6, 0x8

    if-ge v5, v6, :cond_7f2

    iget-wide v9, v7, Lc7/s;->q:J

    add-int v12, v11, v5

    aget-byte v12, v1, v12

    and-int/lit16 v12, v12, 0xff

    const/4 v14, 0x7

    rsub-int/lit8 v15, v5, 0x7

    mul-int/2addr v15, v6

    shl-int v6, v12, v15

    int-to-long v14, v6

    or-long/2addr v9, v14

    iput-wide v9, v7, Lc7/s;->q:J

    add-int/2addr v5, v13

    goto :goto_7da

    :cond_7f2
    add-int/lit8 v5, v8, 0xe

    aget-byte v5, v1, v5

    and-int/lit16 v5, v5, 0xff

    iput v5, v7, Lc7/s;->r:I

    add-int/lit8 v8, v8, 0xf

    array-length v5, v1

    sub-int/2addr v5, v8

    new-array v6, v5, [B

    const/4 v9, 0x0

    invoke-static {v1, v8, v6, v9, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v1, Ljava/lang/String;

    invoke-static/range {v19 .. v19}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-direct {v1, v6, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v1, v7, Lc7/s;->s:Ljava/lang/String;

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v4}, Lk6/a;->r3(I)Lc7/s;

    move-result-object v1

    if-nez v1, :cond_844

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->v3()I

    move-result v1

    if-ge v4, v1, :cond_844

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v7}, Lk6/a;->t(Lc7/s;)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->u3()I

    move-result v4

    add-int/2addr v4, v13

    invoke-virtual {v1, v4}, Lk6/a;->ic(I)V

    :cond_844
    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->u3()I

    move-result v1

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4}, Lk6/a;->v3()I

    move-result v4

    if-ne v1, v4, :cond_968

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lk6/a;->jd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v4}, Lk6/a;->Dd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v13}, Lk6/a;->O9(Z)V

    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v1, v3, v13, v4}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    iget-object v3, v0, Lg6/l;->b:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/4 v1, 0x2

    new-array v3, v1, [B

    fill-array-data v3, :array_992

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v5

    invoke-virtual {v5}, Lk6/a;->y1()B

    move-result v5

    invoke-virtual {v4, v5, v2, v1, v3}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto/16 :goto_968

    :cond_896
    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    invoke-virtual {v4, v13}, Lk6/a;->jd(Z)V

    iget-object v4, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v4

    const/4 v5, 0x7

    aget-byte v1, v1, v5

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v4, v1}, Lk6/a;->Ub(I)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1}, Lk6/a;->v3()I

    move-result v1

    if-nez v1, :cond_8ea

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lk6/a;->jd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v4}, Lk6/a;->Dd(Z)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    invoke-virtual {v1, v13}, Lk6/a;->O9(Z)V

    const/4 v1, 0x2

    new-array v4, v1, [B

    fill-array-data v4, :array_998

    iget-object v5, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v5}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v6

    invoke-virtual {v6}, Lk6/a;->y1()B

    move-result v6

    invoke-virtual {v5, v6, v2, v1, v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto/16 :goto_5cb

    :cond_8ea
    const/4 v1, 0x3

    new-array v4, v1, [B

    fill-array-data v4, :array_99e

    iget-object v5, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v5}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v6

    invoke-virtual {v6}, Lk6/a;->y1()B

    move-result v6

    invoke-virtual {v5, v6, v2, v1, v4}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->T(III[B)V

    goto/16 :goto_5cb

    :pswitch_8ff
    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    const/4 v3, 0x6

    aget-byte v4, v1, v3

    if-ne v4, v13, :cond_90b

    goto :goto_90c

    :cond_90b
    const/4 v13, 0x0

    :goto_90c
    invoke-virtual {v2, v13}, Lk6/a;->Sb(Z)V

    iget-object v2, v0, Lg6/l;->b:Landroid/os/Handler;

    const/16 v4, 0x66

    aget-byte v1, v1, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v4, v1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :cond_91c
    move v3, v7

    array-length v2, v1

    const/16 v4, 0x16

    if-lt v2, v4, :cond_968

    aget-byte v2, v1, v3

    and-int/2addr v2, v13

    if-ne v2, v13, :cond_931

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    invoke-virtual {v2, v13}, Lk6/a;->rf(Z)V

    goto :goto_93b

    :cond_931
    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lk6/a;->rf(Z)V

    :goto_93b
    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    const/4 v3, 0x7

    aget-byte v3, v1, v3

    invoke-virtual {v2, v3}, Lk6/a;->Yb(I)V

    iget-object v2, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v2}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v2

    const/16 v3, 0x8

    aget-byte v1, v1, v3

    invoke-virtual {v2, v1}, Lk6/a;->pf(I)V

    iget-object v1, v0, Lg6/l;->a:Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;

    invoke-virtual {v1}, Lcom/lge/media/lgxboom/bluetooth/controller/BTControllerService;->v0()Lk6/a;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lk6/a;->fc(I)V

    iget-object v1, v0, Lg6/l;->b:Landroid/os/Handler;

    const/16 v2, 0x38

    :goto_962
    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    goto/16 :goto_4a

    :cond_968
    :goto_968
    return-void

    nop

    :pswitch_data_96a
    .packed-switch 0xa
        :pswitch_71
        :pswitch_51
        :pswitch_2b
    .end packed-switch

    :pswitch_data_974
    .packed-switch 0x0
        :pswitch_8ff
        :pswitch_3b8
        :pswitch_21a
        :pswitch_11e
        :pswitch_10a
        :pswitch_f6
        :pswitch_e8
    .end packed-switch

    :array_986
    .array-data 1
        0x1t
        0x0t
    .end array-data

    nop

    :array_98c
    .array-data 1
        0x7t
        0x0t
    .end array-data

    nop

    :array_992
    .array-data 1
        0x3t
        0x0t
    .end array-data

    nop

    :array_998
    .array-data 1
        0x3t
        0x0t
    .end array-data

    nop

    :array_99e
    .array-data 1
        0x1t
        0x1t
        0x0t
    .end array-data
.end method