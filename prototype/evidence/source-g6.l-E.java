    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:1235:0x20de  */
    /* JADX WARN: Code duplicated, block: B:401:0x0983  */
    /* JADX WARN: Code duplicated, block: B:402:0x0986  */
    /* JADX WARN: Code duplicated, block: B:439:0x0aaf  */
    /* JADX WARN: Code duplicated, block: B:442:0x0ac2  */
    /* JADX WARN: Code duplicated, block: B:444:0x0ac7  */
    /* JADX WARN: Code duplicated, block: B:446:0x0ad9  */
    /* JADX WARN: Code duplicated, block: B:448:0x0ade  */
    /* JADX WARN: Code duplicated, block: B:449:0x0aeb  */
    /* JADX WARN: Code duplicated, block: B:451:0x0af0  */
    /* JADX WARN: Code duplicated, block: B:453:0x0afa  */
    /* JADX WARN: Code duplicated, block: B:454:0x0afc  */
    /* JADX WARN: Code duplicated, block: B:456:0x0b01  */
    /* JADX WARN: Code duplicated, block: B:465:0x0b3e  */
    /* JADX WARN: Code duplicated, block: B:467:0x0b43  */
    private void E(int i10, byte[] bArr) {
        int i11;
        Handler handler;
        Message messageObtainMessage;
        boolean zI7;
        int i12;
        int i13;
        int i14;
        Handler handler2;
        int i15;
        int i16;
        BTControllerService bTControllerService;
        byte bY1;
        int i17;
        b7.a aVarY2;
        int i18;
        Handler handler3;
        int i19;
        s8.b bVar;
        Context applicationContext;
        s8.d dVar;
        int iB3;
        String strC;
        s8.b bVar2;
        Context contextM0;
        s8.d dVar2;
        k6.a aVarV0;
        t tVar;
        k6.a aVarV1;
        t tVar2;
        BTControllerService bTControllerService2;
        byte bY2;
        int i20;
        Message messageObtainMessage2;
        Handler handler4;
        yb.a aVarT0;
        ub.l<Long> lVarTimer;
        ac.f fVar;
        c6.c cVarP4;
        c6.c cVarP5;
        c6.c cVarP6;
        yb.a aVarT1;
        ub.l<Long> lVarTimer2;
        ac.f fVar2;
        c6.c cVarP7;
        c6.c cVarP8;
        i7.b bVar3;
        boolean z10;
        c6.c cVarP9;
        s8.d dVar3;
        int i21;
        char cLowSurrogate;
        boolean z11;
        List listI2;
        int i22;
        int i23;
        int i24 = 4;
        int iM3 = 6;
        boolean z12 = true;
        char c10 = bArr[3];
        if (c10 == 2) {
            if ((bArr[4] & 255) < 2) {
                return;
            }
            this.f11394a.v0().Yb(bArr[5]);
            this.f11394a.v0().pf(bArr[6]);
            if (((bArr[4] & 255) < 3 || this.f11394a.v0().x1() != 16) && this.f11394a.v0().x1() != 24) {
                this.f11394a.v0().fc(0);
            } else {
                this.f11394a.v0().fc(bArr[7]);
            }
            if (this.f11394a.v0().x6()) {
                return;
            }
            if (this.f11394a.v0().o7()) {
                if (this.f11394a.v0().Z0() != this.f11394a.v0().O5()) {
                    return;
                }
                this.f11394a.v0().C9(this.f11394a.v0().C3());
                this.f11394a.v0().rc(false);
                handler = this.f11395b;
                i11 = 56;
                messageObtainMessage = handler.obtainMessage(i11);
            }
            i11 = 56;
            handler = this.f11395b;
            messageObtainMessage = handler.obtainMessage(i11);
        } else if (c10 == 29) {
            if ((bArr[4] & 255) != 1 || bArr.length != 6) {
                return;
            }
            if (bArr[5] == 0) {
                this.f11394a.v0().rf(false);
                com.lge.media.lgxboom.playback.d.H0(false);
            } else {
                this.f11394a.v0().rf(true);
                com.lge.media.lgxboom.playback.d.H0(true);
            }
            if (this.f11394a.v0().x6()) {
                return;
            }
            if (this.f11394a.v0().o7()) {
                if (this.f11394a.v0().Z0() != this.f11394a.v0().O5()) {
                    return;
                }
                this.f11394a.v0().C9(this.f11394a.v0().C3());
                this.f11394a.v0().rc(false);
                handler = this.f11395b;
                i11 = 56;
                messageObtainMessage = handler.obtainMessage(i11);
            }
            i11 = 56;
            handler = this.f11395b;
            messageObtainMessage = handler.obtainMessage(i11);
        } else if (c10 == 31) {
            char c11 = bArr[5];
            if (c11 != 0) {
                if (c11 == 1) {
                    if ((bArr[4] & 255) != 4 || bArr.length != 9) {
                        return;
                    }
                    this.f11394a.v0().Z9(0, bArr[6]);
                    this.f11394a.v0().Z9(1, bArr[7]);
                    this.f11394a.v0().Z9(2, bArr[8]);
                    if (this.f11394a.v0().x6()) {
                        return;
                    }
                    if (this.f11394a.v0().o7()) {
                        if (this.f11394a.v0().Y0()[0] != this.f11394a.v0().t1(0) || this.f11394a.v0().Y0()[1] != this.f11394a.v0().t1(1) || this.f11394a.v0().Y0()[2] != this.f11394a.v0().t1(2)) {
                            return;
                        }
                        this.f11394a.v0().B9(new int[]{255, 255, 255});
                        this.f11394a.v0().rc(false);
                    }
                    i11 = 63;
                    handler = this.f11395b;
                } else if (c11 == 2) {
                    if ((bArr[4] & 255) != 9 || bArr.length != 14) {
                        return;
                    }
                    this.f11394a.v0().c0();
                    boolean z13 = false;
                    for (int i25 = 0; i25 < 64 && i25 < t.c.values().length; i25++) {
                        if (!t.c.values()[i25].h() && ((bArr[13 - (i25 / 8)] >> (i25 % 8)) & 1) == 1) {
                            if (this.f11394a.v0().F3() == com.lge.media.lgxboom.bluetooth.controller.a.h.ULTRA_GEAR) {
                                t.c cVar = t.c.values()[i25];
                                if (cVar != t.c.STANDARD) {
                                    this.f11394a.v0().x(new t(cVar));
                                    zI7 = this.f11394a.v0().i7(cVar);
                                }
                            } else {
                                this.f11394a.v0().x(new t(t.c.values()[i25]));
                                if (t.c.values()[i25] == t.c.CUSTOM) {
                                    BTControllerService bTControllerService3 = this.f11394a;
                                    bTControllerService3.S(bTControllerService3.v0().y1(), 103, u.CURRENT_STATUS.c());
                                }
                                zI7 = this.f11394a.v0().i7(t.c.values()[i25]);
                            }
                            z13 |= zI7;
                        }
                    }
                    this.f11394a.v0().ac(z13);
                    handler = this.f11395b;
                    i11 = 123;
                } else if (c11 == 3) {
                    if ((bArr[4] & 255) != 3 || bArr.length != 8) {
                        return;
                    }
                    this.f11394a.v0().aa(0, bArr[6]);
                    this.f11394a.v0().aa(1, bArr[7]);
                    if (this.f11394a.v0().x6()) {
                        return;
                    }
                    if (this.f11394a.v0().o7()) {
                        if (this.f11394a.v0().Y0()[0] != this.f11394a.v0().u1(0) || this.f11394a.v0().Y0()[1] != this.f11394a.v0().u1(1)) {
                            return;
                        }
                        this.f11394a.v0().B9(new int[]{255, 255});
                        this.f11394a.v0().rc(false);
                    }
                    i11 = 63;
                    handler = this.f11395b;
                } else if (c11 != 4) {
                    if (c11 != 5 || (bArr[4] & 255) < 2) {
                        return;
                    }
                    this.f11394a.v0().c0();
                    boolean zI8 = false;
                    for (int i26 = 1; i26 < (bArr[4] & 255); i26++) {
                        int i27 = i26 + 5;
                        this.f11394a.v0().x(new t(t.c.f(bArr[i27] & 255)));
                        zI8 |= this.f11394a.v0().i7(t.c.f(bArr[i27] & 255));
                        if (t.c.f(bArr[i27] & 255) == t.c.CUSTOM || t.c.f(bArr[i27] & 255) == t.c.MY_STYLE) {
                            BTControllerService bTControllerService4 = this.f11394a;
                            bTControllerService4.S(bTControllerService4.v0().y1(), 103, u.CURRENT_STATUS.c());
                        }
                    }
                    this.f11394a.v0().ac(zI8);
                } else {
                    if ((bArr[4] & 255) < 7) {
                        return;
                    }
                    this.f11394a.v0().kf(0, bArr[6]);
                    this.f11394a.v0().jf(0, bArr[7]);
                    this.f11394a.v0().kf(1, bArr[8]);
                    this.f11394a.v0().jf(1, bArr[9]);
                    this.f11394a.v0().kf(2, bArr[10]);
                    this.f11394a.v0().jf(2, bArr[11]);
                }
                messageObtainMessage = handler.obtainMessage(i11);
            } else if ((bArr[4] & 255) != 2 || bArr.length != 7) {
                return;
            } else {
                this.f11394a.v0().Y9(t.c.f(bArr[6] & 255));
            }
            handler = this.f11395b;
            i11 = 63;
            messageObtainMessage = handler.obtainMessage(i11);
        } else {
            if (c10 == 'e') {
                if ((bArr[4] & 255) == 4 && bArr.length == 9) {
                    this.f11394a.v0().Ic((bArr[8] & 255) | ((bArr[5] & 255) << 24) | ((bArr[6] & 255) << 16) | ((bArr[7] & 255) << 8));
                    return;
                }
                return;
            }
            if (c10 != '*') {
                if (c10 == '+') {
                    if ((bArr[4] & 255) == 2 && bArr.length == 7) {
                        this.f11394a.v0().sa(bArr[5] & 255);
                        if (this.f11394a.v0().r4() != -1) {
                            byte[] bArr2 = {(byte) this.f11394a.v0().T1(), (byte) (1 << this.f11394a.v0().r4())};
                            BTControllerService bTControllerService5 = this.f11394a;
                            bTControllerService5.T(bTControllerService5.v0().y1(), 43, 2, bArr2);
                            this.f11394a.v0().od(-1);
                            return;
                        }
                        return;
                    }
                    return;
                }
                if (c10 != '.') {
                    if (c10 != '/') {
                        switch (c10) {
                            case 'D':
                                if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                    if (bArr[5] == 1) {
                                        this.f11394a.v0().hc(true);
                                    } else {
                                        this.f11394a.v0().hc(false);
                                    }
                                    break;
                                }
                                break;
                            case 'E':
                                if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                    this.f11394a.v0().U9((bArr[5] & 255) - 1);
                                    if (!this.f11394a.v0().x6()) {
                                        if (this.f11394a.v0().o7()) {
                                            if (this.f11394a.v0().H0() == this.f11394a.v0().l1()) {
                                                this.f11394a.v0().k9(255);
                                                this.f11394a.v0().rc(false);
                                            }
                                        }
                                        i11 = 73;
                                        handler = this.f11395b;
                                        messageObtainMessage = handler.obtainMessage(i11);
                                    }
                                    break;
                                }
                                break;
                            case 'F':
                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                    Message messageObtainMessage3 = this.f11395b.obtainMessage(76);
                                    messageObtainMessage3.arg1 = bArr[5] & 255;
                                    this.f11395b.sendMessage(messageObtainMessage3);
                                    break;
                                }
                                break;
                            case 'G':
                                if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                    if (bArr[5] == 1) {
                                        this.f11394a.v0().Jc(true);
                                    } else {
                                        this.f11394a.v0().Jc(false);
                                    }
                                    handler = this.f11395b;
                                    i11 = 69;
                                    messageObtainMessage = handler.obtainMessage(i11);
                                    break;
                                }
                                break;
                            case 'H':
                                if ((bArr[4] & 255) >= 2) {
                                    if (bArr[5] == 1) {
                                        this.f11394a.v0().Se(true);
                                        if (bArr[6] == 0) {
                                            this.f11394a.v0().Re(true);
                                            i12 = 0;
                                        } else {
                                            i12 = 0;
                                            this.f11394a.v0().Re(false);
                                        }
                                        if ((bArr[4] & 255) > 4) {
                                            int i28 = bArr[8] & 255;
                                            byte[] bArr3 = new byte[i28];
                                            System.arraycopy(bArr, 9, bArr3, i12, i28);
                                            if (i28 > 0) {
                                                char c12 = bArr[7];
                                                if (c12 == 0) {
                                                    this.f11394a.v0().Te(new String(bArr3, Charset.forName("UTF-8")));
                                                } else if (c12 == 1) {
                                                    this.f11394a.v0().Te(q.e(bArr, 9, i28 + 9));
                                                } else if (c12 == 2) {
                                                    this.f11394a.v0().Te(new String(bArr3, Charset.forName("UTF-8")));
                                                }
                                            }
                                            if ((bArr[4] & 255) > i28 + 4) {
                                                for (int i29 = 0; i29 < this.f11394a.v0().h5(); i29++) {
                                                    if (((bArr[(i28 + 9) - (i29 / 8)] >> (i29 % 8)) & 1) == 1) {
                                                        this.f11394a.v0().ze(i29, true);
                                                    } else {
                                                        this.f11394a.v0().ze(i29, false);
                                                    }
                                                }
                                                if (this.f11394a.v0().v5() != null && this.f11394a.v0().g5(2) && (bArr[4] & 255) > 5 + i28) {
                                                    this.f11394a.v0().wb(bArr[i28 + 10] == 0);
                                                }
                                                if (this.f11394a.v0().v5() != null && this.f11394a.v0().W4(76) && (bArr[4] & 255) > 6 + i28 && this.f11394a.v0().g5(3)) {
                                                    this.f11394a.v0().uf(bArr[i28 + 10] == 1);
                                                    this.f11394a.v0().sf(bArr[i28 + 11] & 255);
                                                    this.f11394a.v0().Zb(255 & bArr[i28 + 12]);
                                                    this.f11394a.v0().tf(bArr[i28 + 13] == 1);
                                                    this.f11394a.v0().gc(0);
                                                    if (!this.f11394a.v0().x6()) {
                                                        if (!this.f11394a.v0().o7()) {
                                                            i13 = 0;
                                                            i14 = 72;
                                                            handler2 = this.f11395b;
                                                            i15 = 100;
                                                        } else if (this.f11394a.v0().a1() == this.f11394a.v0().P5()) {
                                                            this.f11394a.v0().D9(this.f11394a.v0().D3());
                                                            i13 = 0;
                                                            this.f11394a.v0().rc(false);
                                                            handler2 = this.f11395b;
                                                            i15 = 100;
                                                            i14 = 72;
                                                        }
                                                        messageObtainMessage = handler2.obtainMessage(i14, i15, i13);
                                                    }
                                                    break;
                                                }
                                            }
                                        }
                                    } else {
                                        if (this.f11394a.v0().v5() != null) {
                                            t5.a.f19906c.h(this.f11394a.m0(), new t5.b("SppServer", "inputMessageProcessCommonMinorType", new u5.e(u5.e.a.DISCONNECTED, this.f11394a.v0().v5()), "-"));
                                        }
                                        this.f11394a.v0().j0();
                                    }
                                    handler = this.f11395b;
                                    i11 = 72;
                                    messageObtainMessage = handler.obtainMessage(i11);
                                }
                                break;
                            case 'I':
                                switch (bArr[5]) {
                                    case 0:
                                        if ((bArr[4] & 255) == 2 && bArr.length == 7) {
                                            this.f11394a.v0().V9(bArr[6] & 255);
                                            int iM1 = this.f11394a.v0().m1();
                                            if (iM1 != 22) {
                                                if (iM1 == 23) {
                                                    i16 = 73;
                                                    bTControllerService = this.f11394a;
                                                    bY1 = bTControllerService.v0().y1();
                                                } else if (iM1 == 26) {
                                                    BTControllerService bTControllerService6 = this.f11394a;
                                                    bTControllerService6.S(bTControllerService6.v0().y1(), 73, 7);
                                                }
                                                messageObtainMessage = this.f11395b.obtainMessage(86, 1, 0);
                                            } else {
                                                i16 = 73;
                                                bTControllerService = this.f11394a;
                                                bY1 = bTControllerService.v0().y1();
                                                i24 = 3;
                                            }
                                            bTControllerService.S(bY1, i16, i24);
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 1, 0);
                                            break;
                                        }
                                        break;
                                    case 1:
                                        char c13 = bArr[4];
                                        if ((c13 & 255) >= 2 && bArr.length >= 7) {
                                            for (int iO2 = this.f11394a.v0().O2() - (((c13 & 255) - 1) * 8); iO2 < this.f11394a.v0().O2(); iO2++) {
                                                if (((bArr[13 - (iO2 / 8)] >> (iO2 % 8)) & 1) == 1) {
                                                    this.f11394a.v0().Ce(iO2, true);
                                                } else {
                                                    this.f11394a.v0().Ce(iO2, false);
                                                }
                                            }
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 0, 0);
                                            break;
                                        }
                                        break;
                                    case 2:
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            this.f11394a.v0().O();
                                            for (int i30 = 1; i30 < (bArr[4] & 255); i30++) {
                                                this.f11394a.v0().l(bArr[i30 + 5] & 255);
                                            }
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 0, 0);
                                            break;
                                        }
                                        break;
                                    case 3:
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            this.f11394a.v0().Bb(bArr[6] & 255);
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 1, 0);
                                            break;
                                        }
                                        break;
                                    case 4:
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            this.f11394a.v0().Fb(bArr[6] & 255);
                                            this.f11394a.v0().Eb(bArr[7] == 1);
                                            boolean z14 = true;
                                            int i31 = -1;
                                            for (int i32 = 0; i32 < this.f11394a.v0().Z2(); i32++) {
                                                if (this.f11394a.v0().Y2(i32).f4788a == 255) {
                                                    i31 = i32;
                                                }
                                                if (((bArr[(i32 / 8) + 8] >> (i32 % 8)) & 1) == 1) {
                                                    this.f11394a.v0().Y2(i32).f4790c = true;
                                                    z14 = false;
                                                } else {
                                                    this.f11394a.v0().Y2(i32).f4790c = false;
                                                }
                                            }
                                            if (z14 && this.f11394a.v0().Z2() > 0) {
                                                if (i31 == -1) {
                                                    i17 = 0;
                                                    aVarY2 = this.f11394a.v0().Y2(0);
                                                    aVarY2.f4790c = true;
                                                    messageObtainMessage = this.f11395b.obtainMessage(86, 1, i17);
                                                } else {
                                                    this.f11394a.v0().Y2(i31).f4790c = true;
                                                }
                                            }
                                            i17 = 0;
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 1, i17);
                                            break;
                                        }
                                        break;
                                    case 5:
                                        if ((bArr[4] & 255) >= 5 && bArr.length >= 10) {
                                            for (int i33 = 5; iM3 < (bArr[4] & 255) + i33; i33 = 5) {
                                                int i34 = bArr[iM3 + 1];
                                                int i35 = iM3 + 2;
                                                switch (bArr[iM3]) {
                                                    case 21:
                                                        this.f11394a.v0().R();
                                                        for (int i36 = i35; i36 < i35 + i34; i36++) {
                                                            this.f11394a.v0().o(bArr[i36] & 255);
                                                        }
                                                        break;
                                                    case 22:
                                                        this.f11394a.v0().S();
                                                        for (int i37 = i35; i37 < i35 + i34; i37++) {
                                                            this.f11394a.v0().p(bArr[i37] & 255);
                                                        }
                                                        break;
                                                    case 23:
                                                        this.f11394a.v0().Q();
                                                        for (int i38 = i35; i38 < i35 + i34; i38++) {
                                                            this.f11394a.v0().n(bArr[i38] & 255);
                                                        }
                                                        break;
                                                    case 26:
                                                        this.f11394a.v0().P();
                                                        for (int i39 = i35; i39 < i35 + i34; i39++) {
                                                            this.f11394a.v0().m(bArr[i39] & 255);
                                                        }
                                                        break;
                                                    case 27:
                                                        this.f11394a.v0().T();
                                                        for (int i40 = i35; i40 < i35 + i34; i40++) {
                                                            this.f11394a.v0().q(bArr[i40] & 255);
                                                        }
                                                        BTControllerService bTControllerService7 = this.f11394a;
                                                        bTControllerService7.S(bTControllerService7.v0().y1(), 73, 8);
                                                        break;
                                                }
                                                iM3 += i34 + 2;
                                            }
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 0, 0);
                                            break;
                                        }
                                        break;
                                    case 6:
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 2, bArr[6] & 255);
                                            break;
                                        }
                                        break;
                                    case 7:
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            this.f11394a.v0().Db(bArr[6] & 255);
                                            this.f11394a.v0().Cb(bArr[7] == 1);
                                            boolean z15 = true;
                                            int i41 = -1;
                                            for (int i42 = 0; i42 < this.f11394a.v0().V2(); i42++) {
                                                if (this.f11394a.v0().U2(i42).f4788a == 25) {
                                                    i41 = i42;
                                                }
                                                if (bArr[8] == this.f11394a.v0().U2(i42).f4788a) {
                                                    this.f11394a.v0().U2(i42).f4790c = true;
                                                    z15 = false;
                                                } else {
                                                    this.f11394a.v0().U2(i42).f4790c = false;
                                                }
                                            }
                                            if (z15 && this.f11394a.v0().V2() > 0) {
                                                if (i41 == -1) {
                                                    i17 = 0;
                                                    aVarY2 = this.f11394a.v0().U2(0);
                                                    aVarY2.f4790c = true;
                                                    messageObtainMessage = this.f11395b.obtainMessage(86, 1, i17);
                                                } else {
                                                    this.f11394a.v0().U2(i41).f4790c = true;
                                                }
                                            }
                                            i17 = 0;
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 1, i17);
                                            break;
                                        }
                                        break;
                                    case '\b':
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            for (int i43 = 0; i43 < this.f11394a.v0().g3(); i43++) {
                                                if (bArr[6] == this.f11394a.v0().f3(i43).f4788a) {
                                                    this.f11394a.v0().f3(i43).f4790c = true;
                                                    this.f11394a.v0().Ab(this.f11394a.v0().f3(i43).f4788a);
                                                } else {
                                                    this.f11394a.v0().f3(i43).f4790c = false;
                                                }
                                            }
                                            messageObtainMessage = this.f11395b.obtainMessage(86, 1, 0);
                                            break;
                                        }
                                        break;
                                }
                                break;
                            case 'J':
                                if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                    if (bArr[5] == 1) {
                                        this.f11394a.v0().tc(true);
                                    } else {
                                        this.f11394a.v0().tc(false);
                                    }
                                    handler = this.f11395b;
                                    i11 = 63;
                                    messageObtainMessage = handler.obtainMessage(i11);
                                    break;
                                }
                                break;
                            case 'K':
                                if ((bArr[4] & 255) == 5 && bArr.length == 10) {
                                    this.f11394a.v0().Ld(bArr[5] & 255);
                                    this.f11394a.v0().Md((bArr[9] & 255) | ((bArr[6] & 255) << 24) | ((bArr[7] & 255) << 16) | ((bArr[8] & 255) << 8));
                                    handler = this.f11395b;
                                    i11 = 94;
                                    messageObtainMessage = handler.obtainMessage(i11);
                                    break;
                                }
                                break;
                            case 'L':
                                if ((bArr[4] & 255) == 4 && bArr.length == 9) {
                                    this.f11394a.v0().rd((bArr[8] & 255) | ((bArr[5] & 255) << 24) | ((bArr[6] & 255) << 16) | ((bArr[7] & 255) << 8));
                                    break;
                                }
                                break;
                            case 'M':
                                if ((bArr[4] & 255) >= 3) {
                                    this.f11394a.v0().J();
                                    this.f11394a.v0().K();
                                    this.f11394a.v0().L();
                                    this.f11394a.v0().uc(bArr[5] & 255);
                                    int i44 = bArr[6] & 255;
                                    iM3 = this.f11394a.v0().M3() > 0 ? this.f11394a.v0().M3() : 6;
                                    int i45 = 0;
                                    for (int i46 = 0; i46 < i44; i46++) {
                                        for (int i47 = 0; i47 < this.f11394a.v0().V1(); i47++) {
                                            if (bArr[i46 + 7] == this.f11394a.v0().U1(i47).f15632b) {
                                                this.f11394a.v0().f(new n6.j(this.f11394a.v0().U1(i47).f15631a, this.f11394a.v0().U1(i47).f15632b, true));
                                                for (int i48 = 0; i48 < iM3; i48++) {
                                                    this.f11394a.v0().h(new s0(this.f11394a.v0().U1(i47).f15631a, this.f11394a.v0().U1(i47).f15632b, false, i45, i48));
                                                }
                                                i45++;
                                            }
                                        }
                                    }
                                    int i49 = bArr[7 + i44] & 255;
                                    for (int i50 = 0; i50 < i49; i50++) {
                                        for (int i51 = 0; i51 < this.f11394a.v0().R1(); i51++) {
                                            if (bArr[i44 + 8 + i50] == this.f11394a.v0().Q1(i51).f15632b) {
                                                this.f11394a.v0().d(new n6.j(this.f11394a.v0().Q1(i51).f15631a, this.f11394a.v0().Q1(i51).f15632b, true));
                                            }
                                        }
                                    }
                                    if (this.f11394a.v0().O1(0) != null) {
                                        this.f11394a.v0().O1(0).f17232d = this.f11394a.v0().S1(0);
                                    }
                                    if (this.f11394a.v0().O1(1) != null) {
                                        this.f11394a.v0().O1(1).f17232d = this.f11394a.v0().S1(1);
                                    }
                                    if (this.f11394a.v0().O1(2) != null) {
                                        this.f11394a.v0().O1(2).f17232d = this.f11394a.v0().S1(2);
                                    }
                                    if (this.f11394a.v0().O1(3) != null) {
                                        this.f11394a.v0().O1(3).f17232d = this.f11394a.v0().S1(3);
                                    }
                                }
                                break;
                            case 'N':
                                if ((bArr[4] & 255) == 3 && bArr.length == 8) {
                                    this.f11394a.v0().vb(bArr[5]);
                                    this.f11394a.v0().ub(bArr[6]);
                                    this.f11394a.v0().tb(bArr[7]);
                                    s8.b.f19519a.a(this.f11394a.m0(), s8.d.DEV_KARAOKE_PITCH);
                                    if (!this.f11394a.v0().x6()) {
                                        if (this.f11394a.v0().o7()) {
                                            if (this.f11394a.v0().O0() != 255 && this.f11394a.v0().O0() == this.f11394a.v0().M2()) {
                                                this.f11394a.v0().r9(255);
                                                this.f11394a.v0().rc(false);
                                            }
                                        }
                                        messageObtainMessage = this.f11395b.obtainMessage(105);
                                    }
                                    break;
                                }
                                break;
                            default:
                                switch (c10) {
                                    case 'Q':
                                        if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                            this.f11394a.v0().nf((bArr[5] & 255) == 1);
                                            this.f11395b.sendMessage(this.f11395b.obtainMessage(105));
                                            s8.b.f19519a.b(this.f11394a.m0(), s8.d.DEV_KARAOKE_VOICE_CANCELLER, this.f11394a.v0().B8() ? "on" : "off");
                                            break;
                                        }
                                        break;
                                    case 'R':
                                        if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                            this.f11394a.v0().zb(bArr[5] & 255);
                                            handler = this.f11395b;
                                            i11 = 106;
                                            messageObtainMessage = handler.obtainMessage(i11);
                                            break;
                                        }
                                        break;
                                    case 'S':
                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                            int i52 = bArr[5] & 255;
                                            int i53 = bArr[6] & 255;
                                            if (i52 >= 0 && i53 >= 0) {
                                                HashMap map = new HashMap();
                                                int i54 = (i53 / 8) + (i53 % 8 != 0 ? 1 : 0);
                                                for (int i55 = 0; i55 < i52; i55++) {
                                                    boolean[] zArr = new boolean[i53];
                                                    int i56 = 0;
                                                    for (int i57 = 0; i57 < i53; i57++) {
                                                        int i58 = i57 / 8;
                                                        i56 = i58 >= 1 ? i56 + i58 : 0;
                                                        int i59 = 1 << (i57 % 8);
                                                        zArr[i57] = ((bArr[((i55 + 8) + (i55 * i54)) + i56] & i59) & i59) != 0;
                                                    }
                                                    map.put(Integer.valueOf(bArr[i55 + 7 + (i55 * i54)] & 255), zArr);
                                                }
                                                for (int i60 = 0; i60 < this.f11394a.v0().Z1(); i60++) {
                                                    if (this.f11394a.v0().Y1(i60).f15632b != 4) {
                                                        for (int i61 = 0; i61 < i53; i61++) {
                                                            if (this.f11394a.v0().Y1(i60).f17258e == i61) {
                                                                this.f11394a.v0().Be(i60, true);
                                                            }
                                                        }
                                                    } else if (this.f11394a.v0().Y1(i60).f17258e == 0) {
                                                        this.f11394a.v0().Be(i60, true);
                                                    }
                                                }
                                                this.f11394a.v0().ta(i52, i53, map);
                                                break;
                                            }
                                        }
                                        break;
                                    default:
                                        switch (c10) {
                                            case 'U':
                                                if ((bArr[4] & 255) == 4 && bArr.length == 9) {
                                                    this.f11394a.v0().vf((bArr[8] & 255) | ((bArr[5] & 255) << 24) | ((bArr[6] & 255) << 16) | ((bArr[7] & 255) << 8));
                                                    break;
                                                }
                                                break;
                                            case 'V':
                                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                    if (bArr[5] == 1) {
                                                        this.f11394a.v0().Ib(true);
                                                        i18 = 0;
                                                    } else {
                                                        i18 = 0;
                                                        this.f11394a.v0().Ib(false);
                                                    }
                                                    handler3 = this.f11395b;
                                                    i19 = 86;
                                                    messageObtainMessage = handler3.obtainMessage(73, i19, i18);
                                                    break;
                                                }
                                                break;
                                            case 'W':
                                                if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                    this.f11394a.v0().cc(bArr[5]);
                                                    this.f11394a.v0().bc(bArr[6]);
                                                    bVar = s8.b.f19519a;
                                                    applicationContext = this.f11394a.getApplicationContext();
                                                    dVar = s8.d.DEV_KARAOKE_MIC_VOL;
                                                    iB3 = this.f11394a.v0().B3();
                                                    strC = String.valueOf(iB3);
                                                    bVar.b(applicationContext, dVar, strC);
                                                    messageObtainMessage = this.f11395b.obtainMessage(105);
                                                    break;
                                                }
                                                break;
                                            case 'X':
                                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                    this.f11394a.v0().Ga(bArr[5]);
                                                    bVar = s8.b.f19519a;
                                                    applicationContext = this.f11394a.getApplicationContext();
                                                    dVar = s8.d.DEV_KARAOKE_ECHO;
                                                    strC = this.f11394a.v0().k2() == 2 ? "echo2" : this.f11394a.v0().k2() == 1 ? "echo1" : "off";
                                                    bVar.b(applicationContext, dVar, strC);
                                                    messageObtainMessage = this.f11395b.obtainMessage(105);
                                                    break;
                                                }
                                                break;
                                            case 'Y':
                                                char c14 = bArr[5];
                                                if (c14 != 0) {
                                                    if (c14 == 1 && (bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                        for (int i62 = 0; i62 < this.f11394a.v0().M5(); i62++) {
                                                            if (((bArr[13 - (i62 / 8)] >> (i62 % 8)) & 1) == 1) {
                                                                this.f11394a.v0().Ee(i62, true);
                                                            } else {
                                                                this.f11394a.v0().Ee(i62, false);
                                                            }
                                                        }
                                                    }
                                                } else if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                    this.f11394a.v0().ba(bArr[6] & 255);
                                                    bVar = s8.b.f19519a;
                                                    applicationContext = this.f11394a.getApplicationContext();
                                                    dVar = s8.d.DEV_KARAOKE_VOCAL_EFFECT;
                                                    strC = t8.j.f20105a.c(this.f11394a.v0().v1());
                                                    bVar.b(applicationContext, dVar, strC);
                                                }
                                                messageObtainMessage = this.f11395b.obtainMessage(105);
                                                break;
                                            case 'Z':
                                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                    if (bArr[5] == 1) {
                                                        this.f11394a.v0().L8(true);
                                                        i18 = 0;
                                                    } else {
                                                        i18 = 0;
                                                        this.f11394a.v0().L8(false);
                                                    }
                                                    handler3 = this.f11395b;
                                                    i19 = 90;
                                                    messageObtainMessage = handler3.obtainMessage(73, i19, i18);
                                                    break;
                                                }
                                                break;
                                            case '[':
                                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                    this.f11394a.v0().Oe(bArr[5] == 1);
                                                    handler = this.f11395b;
                                                    i11 = 106;
                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                    break;
                                                }
                                                break;
                                            case '\\':
                                                char c15 = bArr[5];
                                                if (c15 != 0) {
                                                    if (c15 == 1 && (bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                        if (this.f11394a.v0().F3() == com.lge.media.lgxboom.bluetooth.controller.a.h.ULTRA_GEAR) {
                                                            this.f11394a.v0().c0();
                                                            this.f11394a.v0().m0();
                                                            this.f11394a.v0().l0();
                                                            for (int i63 = 1; i63 < (bArr[4] & 255); i63++) {
                                                                int i64 = i63 + 5;
                                                                this.f11394a.v0().x(new t(t.c.g(bArr[i64] & 255)));
                                                                char c16 = bArr[i64];
                                                                if (c16 != 3) {
                                                                    switch (c16) {
                                                                        case '\b':
                                                                            aVarV0 = this.f11394a.v0();
                                                                            tVar = new t(t.c.ULTRA_GEAR_CINEMA);
                                                                            break;
                                                                        case '\t':
                                                                            aVarV1 = this.f11394a.v0();
                                                                            tVar2 = new t(t.c.ULTRA_GEAR_DTS_HEADPHONE_X);
                                                                            aVarV1.C(tVar2);
                                                                            break;
                                                                        case '\n':
                                                                            k6.a aVarV2 = this.f11394a.v0();
                                                                            t.c cVar2 = t.c.ULTRA_GEAR_CUSTOM;
                                                                            aVarV2.B(new t(cVar2));
                                                                            aVarV1 = this.f11394a.v0();
                                                                            tVar2 = new t(cVar2);
                                                                            aVarV1.C(tVar2);
                                                                            break;
                                                                    }
                                                                } else {
                                                                    aVarV0 = this.f11394a.v0();
                                                                    tVar = new t(t.c.EQ_ON_OFF_SOUND_BOOST);
                                                                }
                                                                aVarV0.B(tVar);
                                                            }
                                                        } else {
                                                            this.f11394a.v0().c0();
                                                            boolean zI9 = false;
                                                            for (int i65 = 1; i65 < (bArr[4] & 255); i65++) {
                                                                int i66 = i65 + 5;
                                                                this.f11394a.v0().x(new t(t.c.g(bArr[i66] & 255)));
                                                                zI9 = this.f11394a.v0().F3() == com.lge.media.lgxboom.bluetooth.controller.a.h.PORTABLE_PN ? true : this.f11394a.v0().i7(t.c.g(bArr[i66] & 255)) | zI9;
                                                            }
                                                            this.f11394a.v0().ac(zI9);
                                                        }
                                                        BTControllerService bTControllerService8 = this.f11394a;
                                                        bTControllerService8.S(bTControllerService8.v0().y1(), 92, 2);
                                                    }
                                                } else if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                    this.f11394a.v0().s1().clear();
                                                    for (int i67 = 0; i67 < this.f11394a.v0().Ef(); i67++) {
                                                        this.f11394a.v0().J4(i67).e(((bArr[6] & 255) & (1 << i67)) != 0);
                                                        if (this.f11394a.v0().J4(i67).c()) {
                                                            this.f11394a.v0().s1().add(this.f11394a.v0().J4(i67).b());
                                                            if (this.f11394a.v0().F3() == com.lge.media.lgxboom.bluetooth.controller.a.h.ULTRA_GEAR) {
                                                                bVar2 = s8.b.f19519a;
                                                                contextM0 = this.f11394a.m0();
                                                                dVar2 = s8.d.DEV_ULTRAGEAR_EQ;
                                                            } else {
                                                                bVar2 = s8.b.f19519a;
                                                                contextM0 = this.f11394a.m0();
                                                                dVar2 = s8.d.DEV_EQ;
                                                            }
                                                            bVar2.b(contextM0, dVar2, String.valueOf(this.f11394a.v0().J4(i67).b().d()));
                                                        }
                                                    }
                                                    if (this.f11394a.v0().F3() != com.lge.media.lgxboom.bluetooth.controller.a.h.ULTRA_GEAR && this.f11394a.v0().s1().size() == 0) {
                                                        this.f11394a.v0().s1().add(t.c.STANDARD);
                                                    }
                                                }
                                                handler = this.f11395b;
                                                i11 = 63;
                                                messageObtainMessage = handler.obtainMessage(i11);
                                                break;
                                            case ']':
                                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                    this.f11394a.v0().kb((bArr[5] & 255) == 1);
                                                    handler = this.f11395b;
                                                    i11 = 72;
                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                    break;
                                                }
                                                break;
                                            case '^':
                                                if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                    this.f11394a.v0().mc(bArr[5] & 255);
                                                    handler = this.f11395b;
                                                    i11 = 72;
                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                    break;
                                                }
                                                break;
                                            default:
                                                switch (c10) {
                                                    case '`':
                                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                            String str = new String(bArr, 0, i10, Charset.forName("UTF-8"));
                                                            int i68 = bArr[5] & 255;
                                                            if (i68 == 0) {
                                                                messageObtainMessage = this.f11395b.obtainMessage(73, 96, 0, Integer.valueOf(bArr[6] & 255));
                                                            } else if (i68 != 1) {
                                                                if (i68 == 2) {
                                                                    if ((bArr[6] & 255) == 0) {
                                                                        this.f11394a.v0().sd(false);
                                                                    } else {
                                                                        this.f11394a.v0().td(false);
                                                                    }
                                                                }
                                                                messageObtainMessage = this.f11395b.obtainMessage(73);
                                                            } else {
                                                                if ((bArr[6] & 255) == 0) {
                                                                    this.f11394a.v0().sd(true);
                                                                    this.f11394a.v0().Ge(str.substring(7, str.length()));
                                                                } else {
                                                                    this.f11394a.v0().td(true);
                                                                    this.f11394a.v0().He(str.substring(7, str.length()));
                                                                }
                                                                messageObtainMessage = this.f11395b.obtainMessage(73, 96, 1, Integer.valueOf(bArr[6] & 255));
                                                            }
                                                            break;
                                                        }
                                                        break;
                                                    case 'a':
                                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                            int i69 = bArr[5] & 255;
                                                            if (i69 == 0) {
                                                                this.f11394a.v0().zc(bArr[6] == 1);
                                                            } else if (i69 == 1) {
                                                                this.f11394a.v0().b0();
                                                                for (int i70 = 0; i70 < 8; i70++) {
                                                                    if (((bArr[6] >> (i70 % 8)) & 1) == 1) {
                                                                        this.f11394a.v0().w(true);
                                                                    } else {
                                                                        this.f11394a.v0().w(false);
                                                                    }
                                                                }
                                                                for (int i71 = 0; i71 < this.f11394a.v0().J8(); i71++) {
                                                                    if (this.f11394a.v0().D7(i71)) {
                                                                        if (i71 == 0) {
                                                                            BTControllerService bTControllerService9 = this.f11394a;
                                                                            bTControllerService9.R(bTControllerService9.v0().y1(), 98);
                                                                            bTControllerService2 = this.f11394a;
                                                                            bY2 = bTControllerService2.v0().y1();
                                                                            i20 = 99;
                                                                        } else if (i71 == 1) {
                                                                            bTControllerService2 = this.f11394a;
                                                                            bY2 = bTControllerService2.v0().y1();
                                                                            i20 = 96;
                                                                        }
                                                                        bTControllerService2.R(bY2, i20);
                                                                    }
                                                                }
                                                            }
                                                            messageObtainMessage = this.f11395b.obtainMessage(73, 97, 0);
                                                            break;
                                                        }
                                                        break;
                                                    case 'b':
                                                        if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                            this.f11394a.v0().d0();
                                                            this.f11394a.v0().e0();
                                                            for (int i72 = 0; i72 < (bArr[4] & 255); i72++) {
                                                                for (int i73 = 0; i73 < this.f11394a.v0().R1(); i73++) {
                                                                    if (bArr[i72 + 5] == this.f11394a.v0().Q1(i73).f15632b) {
                                                                        this.f11394a.v0().y(new n6.j(this.f11394a.v0().Q1(i73).f15631a, this.f11394a.v0().Q1(i73).f15632b, true));
                                                                        this.f11394a.v0().z(0);
                                                                    }
                                                                }
                                                            }
                                                            messageObtainMessage = this.f11395b.obtainMessage(73);
                                                            break;
                                                        }
                                                        break;
                                                    case 'c':
                                                        if ((bArr[4] & 255) >= 1 && bArr.length >= 6) {
                                                            this.f11394a.v0().Nd(bArr[5] & 255);
                                                            for (int i74 = 0; i74 < this.f11394a.v0().N4(); i74++) {
                                                                this.f11394a.v0().Od(i74, bArr[i74 + 6] & 255);
                                                            }
                                                            if (!this.f11394a.v0().x6()) {
                                                                if (this.f11394a.v0().o7()) {
                                                                    for (int i75 = 0; i75 < this.f11394a.v0().N4(); i75++) {
                                                                        if (this.f11394a.v0().M4(i75).f15632b == this.f11394a.v0().L4()) {
                                                                            if (this.f11394a.v0().X0() != 255 && this.f11394a.v0().X0() == this.f11394a.v0().O4(i75)) {
                                                                                this.f11394a.v0().A9(255);
                                                                                this.f11394a.v0().rc(false);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                messageObtainMessage = this.f11395b.obtainMessage(73);
                                                            }
                                                            break;
                                                        }
                                                        break;
                                                    default:
                                                        switch (c10) {
                                                            case 'g':
                                                                int i76 = f.f11420a[u.b(bArr[5]).ordinal()];
                                                                if (i76 != 1) {
                                                                    if (i76 != 2) {
                                                                        if (i76 == 3 && (bArr[4] & 255) >= 6) {
                                                                            for (int i77 = 0; i77 < this.f11394a.v0().L1().b(); i77++) {
                                                                                int i78 = i77 * 4;
                                                                                int i79 = i78 + 8;
                                                                                i7.b bVar4 = (i7.b) this.f11394a.v0().L1().a().get(((bArr[i78 + 6] & 255) << 8) | (bArr[i78 + 7] & 255));
                                                                                if (bVar4 != null) {
                                                                                    bVar4.h(bArr[i79]);
                                                                                    bVar4.i(bArr[i78 + 9] == v.DEFAULT.b());
                                                                                }
                                                                            }
                                                                        }
                                                                    } else if ((bArr[4] & 255) >= 5) {
                                                                        try {
                                                                            i7.b bVar5 = (i7.b) this.f11394a.v0().L1().a().get(((bArr[6] & 255) << 8) | (bArr[7] & 255));
                                                                            if (bVar5 != null) {
                                                                                bVar5.h(bArr[8]);
                                                                                if (bArr[9] != v.DEFAULT.b()) {
                                                                                    z12 = false;
                                                                                }
                                                                                bVar5.i(z12);
                                                                                if (!this.f11394a.v0().x6()) {
                                                                                    if (!this.f11394a.v0().o7()) {
                                                                                        messageObtainMessage2 = this.f11395b.obtainMessage(63);
                                                                                        handler4 = this.f11395b;
                                                                                    } else if (bVar5.c() == bVar5.d()) {
                                                                                        bVar5.g(-128);
                                                                                        this.f11394a.v0().rc(false);
                                                                                        messageObtainMessage2 = this.f11395b.obtainMessage(63);
                                                                                        handler4 = this.f11395b;
                                                                                    }
                                                                                    handler4.sendMessage(messageObtainMessage2);
                                                                                }
                                                                            }
                                                                        } catch (NullPointerException e10) {
                                                                            e10.printStackTrace();
                                                                            return;
                                                                        }
                                                                    }
                                                                } else if ((bArr[4] & 255) >= 8) {
                                                                    int i80 = bArr[6] & 255;
                                                                    this.f11394a.v0().ka(new i7.d(i80));
                                                                    for (int i81 = 0; i81 < i80; i81++) {
                                                                        int i82 = i81 * 6;
                                                                        int i83 = ((bArr[i82 + 7] & 255) << 8) | (bArr[i82 + 8] & 255);
                                                                        this.f11394a.v0().L1().a().put(i83, i7.b.a(i83, bArr[i82 + 10], bArr[i82 + 11]).g(bArr[i82 + 9]).h(bArr[i82 + 12] == v.DEFAULT.b()).f());
                                                                    }
                                                                }
                                                                handler = this.f11395b;
                                                                i11 = 63;
                                                                messageObtainMessage = handler.obtainMessage(i11);
                                                                break;
                                                            case 'h':
                                                                if ((bArr[4] & 255) >= 1) {
                                                                    this.f11394a.v0().U8(p.b(bArr[5]));
                                                                    handler = this.f11395b;
                                                                    i11 = 58;
                                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                                }
                                                                break;
                                                            case 'i':
                                                                int i84 = f.f11421b[c6.c.b.b(bArr[5]).ordinal()];
                                                                if (i84 != 1 && i84 != 2 && i84 != 3) {
                                                                    if (i84 == 4 && (bArr[4] & 255) >= 2 && this.f11394a.v0().G3().size() == 0) {
                                                                        for (int i85 = 1; i85 < (bArr[4] & 255); i85++) {
                                                                            this.f11394a.v0().G3().add(new c6.c(c6.c.e.b(bArr[i85 + 5])));
                                                                        }
                                                                        for (c6.c cVar3 : this.f11394a.v0().G3()) {
                                                                            BTControllerService bTControllerService10 = this.f11394a;
                                                                            bTControllerService10.S(bTControllerService10.v0().y1(), 106, cVar3.e().c());
                                                                        }
                                                                        handler = this.f11395b;
                                                                        i11 = 113;
                                                                        messageObtainMessage = handler.obtainMessage(i11);
                                                                    }
                                                                    break;
                                                                } else if ((bArr[4] & 255) >= 2) {
                                                                    c6.c.e eVarY4 = this.f11394a.v0().y4();
                                                                    this.f11394a.v0().yd(c6.c.e.b(bArr[6]));
                                                                    this.f11395b.sendMessage(this.f11395b.obtainMessage(111));
                                                                    if (this.f11394a.v0().G4() > 0 && this.f11394a.v0().s7() && eVarY4 != this.f11394a.v0().y4()) {
                                                                        this.f11394a.v0().qc(true);
                                                                        aVarT0 = this.f11394a.t0();
                                                                        lVarTimer = ub.l.timer(300L, TimeUnit.MILLISECONDS);
                                                                        fVar = new ac.f() { // from class: g6.f
                                                                            @Override // ac.f
                                                                            public final void a(Object obj) {
                                                                                this.f11386a.O((Long) obj);
                                                                            }
                                                                        };
                                                                        aVarT0.c(lVarTimer.subscribe(fVar));
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                            case 'j':
                                                                if ((bArr[4] & 255) >= 2 && (cVarP4 = this.f11394a.v0().P4(bArr[5])) != null && cVarP4.f().size() == 0) {
                                                                    for (int i86 = 1; i86 < (bArr[4] & 255); i86++) {
                                                                        cVarP4.f().add(c6.c.f.b(bArr[i86 + 5]));
                                                                    }
                                                                    Iterator it = cVarP4.f().iterator();
                                                                    while (it.hasNext()) {
                                                                        int i87 = f.f11422c[((c6.c.f) it.next()).ordinal()];
                                                                        if (i87 == 1) {
                                                                            BTControllerService bTControllerService11 = this.f11394a;
                                                                            bTControllerService11.T(bTControllerService11.v0().y1(), 108, 2, new byte[]{cVarP4.e().c(), c6.c.EnumC0091c.CURRENT_STATUS.c()});
                                                                            BTControllerService bTControllerService12 = this.f11394a;
                                                                            bTControllerService12.T(bTControllerService12.v0().y1(), 108, 2, new byte[]{cVarP4.e().c(), c6.c.EnumC0091c.SUPPORTED_EQ_LIST.c()});
                                                                        } else if (i87 == 2) {
                                                                            BTControllerService bTControllerService13 = this.f11394a;
                                                                            bTControllerService13.T(bTControllerService13.v0().y1(), 109, 2, new byte[]{cVarP4.e().c(), c6.c.d.CURRENT_STATUS.c()});
                                                                            BTControllerService bTControllerService14 = this.f11394a;
                                                                            bTControllerService14.T(bTControllerService14.v0().y1(), 109, 2, new byte[]{cVarP4.e().c(), c6.c.d.SUPPORTED_COLOR_SET_LIST.c()});
                                                                        } else if (i87 == 3) {
                                                                            BTControllerService bTControllerService15 = this.f11394a;
                                                                            bTControllerService15.T(bTControllerService15.v0().y1(), 110, 2, new byte[]{cVarP4.e().c(), c6.c.g.CURRENT_STATUS.b()});
                                                                        } else if (i87 == 4) {
                                                                            BTControllerService bTControllerService16 = this.f11394a;
                                                                            bTControllerService16.T(bTControllerService16.v0().y1(), 115, 2, new byte[]{cVarP4.e().c(), c6.c.a.CURRENT_STATUS.b()});
                                                                        }
                                                                    }
                                                                    handler = this.f11395b;
                                                                    i11 = 111;
                                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                                    break;
                                                                }
                                                                break;
                                                            default:
                                                                switch (c10) {
                                                                    case 'l':
                                                                        if ((bArr[4] & 255) >= 2 && (cVarP5 = this.f11394a.v0().P4(bArr[5])) != null) {
                                                                            int i88 = f.f11423d[c6.c.EnumC0091c.b(bArr[6]).ordinal()];
                                                                            if (i88 == 1 || i88 == 2) {
                                                                                cVarP5.s(t.c.f(bArr[7] & 255));
                                                                            } else if (i88 == 3 && cVarP5.k().size() == 0) {
                                                                                boolean zI10 = false;
                                                                                for (int i89 = 2; i89 < (bArr[4] & 255); i89++) {
                                                                                    int i90 = i89 + 5;
                                                                                    cVarP5.k().add(new t(t.c.f(bArr[i90] & 255)));
                                                                                    zI10 |= this.f11394a.v0().i7(t.c.f(bArr[i90] & 255));
                                                                                    if (t.c.f(bArr[i90] & 255) == t.c.CUSTOM || t.c.f(bArr[i90] & 255) == t.c.MY_STYLE) {
                                                                                        BTControllerService bTControllerService17 = this.f11394a;
                                                                                        bTControllerService17.T(bTControllerService17.v0().y1(), 111, 2, new byte[]{cVarP5.e().c(), u.CURRENT_STATUS.c()});
                                                                                    }
                                                                                }
                                                                                this.f11394a.v0().ac(zI10);
                                                                            }
                                                                            messageObtainMessage = this.f11395b.obtainMessage(112);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case 'm':
                                                                        if ((bArr[4] & 255) >= 2 && (cVarP6 = this.f11394a.v0().P4(bArr[5])) != null) {
                                                                            switch (f.f11424e[c6.c.d.b(bArr[6]).ordinal()]) {
                                                                                case 1:
                                                                                    cVarP6.r(c6.b.a.b(bArr[7], cVarP6.e()));
                                                                                    cVarP6.n(bArr[8] & 255);
                                                                                    break;
                                                                                case 2:
                                                                                    c6.b.a aVarH = cVarP6.h();
                                                                                    cVarP6.r(c6.b.a.b(bArr[7], cVarP6.e()));
                                                                                    s8.b.f19519a.b(this.f11394a.getApplicationContext(), s8.d.DEV_MOOD_LIGHTING, w(cVarP6.e(), cVarP6.h()));
                                                                                    if (this.f11394a.v0().G4() > 0 && this.f11394a.v0().s7() && aVarH != cVarP6.h()) {
                                                                                        this.f11394a.v0().qc(true);
                                                                                        aVarT1 = this.f11394a.t0();
                                                                                        lVarTimer2 = ub.l.timer(300L, TimeUnit.MILLISECONDS);
                                                                                        fVar2 = new ac.f() { // from class: g6.g
                                                                                            @Override // ac.f
                                                                                            public final void a(Object obj) {
                                                                                                this.f11387a.P((Long) obj);
                                                                                            }
                                                                                        };
                                                                                        aVarT1.c(lVarTimer2.subscribe(fVar2));
                                                                                    }
                                                                                    break;
                                                                                case 3:
                                                                                    if ((bArr[4] & 255) >= 7) {
                                                                                        c6.b bVarD = cVarP6.d(c6.b.a.b(bArr[7], cVarP6.e()));
                                                                                        int i91 = bArr[8];
                                                                                        if (bVarD != null && i91 < bVarD.b().size()) {
                                                                                            bVarD.b().set(i91, new c6.a(bArr[9] & 255, bArr[10] & 255, bArr[11] & 255));
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 4:
                                                                                    if ((bArr[4] & 255) >= 3) {
                                                                                        int iB = cVarP6.b();
                                                                                        cVarP6.n(bArr[7] & 255);
                                                                                        if (this.f11394a.v0().G4() > 0 && this.f11394a.v0().s7() && iB != cVarP6.b()) {
                                                                                            this.f11394a.v0().qc(true);
                                                                                            aVarT1 = this.f11394a.t0();
                                                                                            lVarTimer2 = ub.l.timer(300L, TimeUnit.MILLISECONDS);
                                                                                            fVar2 = new ac.f() { // from class: g6.h
                                                                                                @Override // ac.f
                                                                                                public final void a(Object obj) {
                                                                                                    this.f11388a.Q((Long) obj);
                                                                                                }
                                                                                            };
                                                                                            aVarT1.c(lVarTimer2.subscribe(fVar2));
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 5:
                                                                                    if (cVarP6.c().size() == 0) {
                                                                                        for (int i92 = 2; i92 < (bArr[4] & 255); i92++) {
                                                                                            c6.b bVar6 = new c6.b(c6.b.a.b(bArr[i92 + 5], cVarP6.e()));
                                                                                            cVarP6.c().add(bVar6);
                                                                                            BTControllerService bTControllerService18 = this.f11394a;
                                                                                            bTControllerService18.T(bTControllerService18.v0().y1(), 109, 3, new byte[]{cVarP6.e().c(), c6.c.d.SUPPORTED_COLOR_SET_INFO.c(), bVar6.c().c()});
                                                                                        }
                                                                                        this.f11395b.sendMessage(this.f11395b.obtainMessage(113));
                                                                                    }
                                                                                    break;
                                                                                case 6:
                                                                                    if ((bArr[4] & 255) >= 4) {
                                                                                        c6.b bVarD2 = cVarP6.d(c6.b.a.b(bArr[7], cVarP6.e()));
                                                                                        int i93 = bArr[8] & 255;
                                                                                        if (bVarD2 != null && (bArr[4] & 255) <= (i93 * 3) + 4) {
                                                                                            bVarD2.b().clear();
                                                                                            for (int i94 = 4; i94 + 2 < (bArr[4] & 255); i94 += 3) {
                                                                                                bVarD2.b().add(new c6.a(bArr[i94 + 5] & 255, bArr[i94 + 6] & 255, bArr[i94 + 7] & 255));
                                                                                            }
                                                                                        }
                                                                                        this.f11395b.sendMessage(this.f11395b.obtainMessage(113));
                                                                                    }
                                                                                    break;
                                                                            }
                                                                            messageObtainMessage = this.f11395b.obtainMessage(112);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case 'n':
                                                                        if ((bArr[4] & 255) >= 2 && (cVarP7 = this.f11394a.v0().P4(bArr[5])) != null) {
                                                                            boolean zM = cVarP7.m();
                                                                            cVarP7.q(bArr[6] == 1);
                                                                            this.f11395b.sendMessage(this.f11395b.obtainMessage(112));
                                                                            if (this.f11394a.v0().G4() > 0 && this.f11394a.v0().s7() && zM != cVarP7.m()) {
                                                                                this.f11394a.v0().qc(true);
                                                                                aVarT0 = this.f11394a.t0();
                                                                                lVarTimer = ub.l.timer(300L, TimeUnit.MILLISECONDS);
                                                                                fVar = new ac.f() { // from class: g6.i
                                                                                    @Override // ac.f
                                                                                    public final void a(Object obj) {
                                                                                        this.f11389a.R((Long) obj);
                                                                                    }
                                                                                };
                                                                                aVarT0.c(lVarTimer.subscribe(fVar));
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                    case 'o':
                                                                        if ((bArr[4] & 255) >= 5 && (cVarP8 = this.f11394a.v0().P4(bArr[5])) != null) {
                                                                            int i95 = f.f11420a[u.b(bArr[6]).ordinal()];
                                                                            if (i95 != 1) {
                                                                                if (i95 != 2) {
                                                                                    if (i95 == 3 && (bArr[4] & 255) >= 5) {
                                                                                        for (int i96 = 0; i96 < this.f11394a.v0().L1().b(); i96++) {
                                                                                            int i97 = i96 * 3;
                                                                                            int i98 = i97 + 8;
                                                                                            int i99 = (bArr[i97 + 7] & 255) << 8;
                                                                                            int i100 = i97 + 9;
                                                                                            i7.b bVar7 = (i7.b) cVarP8.g().a().get(i99 | (bArr[i98] & 255));
                                                                                            if (bVar7 != null) {
                                                                                                bVar7.h(bArr[i100]);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                } else if ((bArr[4] & 255) >= 5 && (bVar3 = (i7.b) cVarP8.g().a().get(((bArr[7] & 255) << 8) | (255 & bArr[8]))) != null) {
                                                                                    bVar3.h(bArr[9]);
                                                                                    if (!this.f11394a.v0().x6()) {
                                                                                        if (this.f11394a.v0().o7()) {
                                                                                            if (bVar3.c() == bVar3.d()) {
                                                                                                bVar3.g(-128);
                                                                                                this.f11394a.v0().rc(false);
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            } else if ((bArr[4] & 255) >= 8) {
                                                                                int i101 = bArr[7] & 255;
                                                                                cVarP8.o(new i7.d(i101));
                                                                                for (int i102 = 0; i102 < i101; i102++) {
                                                                                    int i103 = i102 * 5;
                                                                                    int i104 = ((bArr[i103 + 8] & 255) << 8) | (bArr[i103 + 9] & 255);
                                                                                    cVarP8.g().a().put(i104, i7.b.a(i104, bArr[i103 + 11], bArr[i103 + 12]).g(bArr[i103 + 10]).f());
                                                                                }
                                                                            }
                                                                            messageObtainMessage = this.f11395b.obtainMessage(112);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case 'p':
                                                                        if (u.b(bArr[5]) == u.NOTIFY_EDIT_MODE) {
                                                                            handler = this.f11395b;
                                                                            i11 = 117;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                        }
                                                                        break;
                                                                    case 'q':
                                                                        if ((bArr[4] & 255) < 1 || bArr.length < 6) {
                                                                            switch (f.f11425f[d6.a.EnumC0150a.b(bArr[5]).ordinal()]) {
                                                                                case 1:
                                                                                case 2:
                                                                                case 3:
                                                                                    if ((bArr[4] & 255) >= 2) {
                                                                                        this.f11394a.v0().Ad(d6.a.b.b(bArr[6]));
                                                                                        handler = this.f11395b;
                                                                                        i11 = 128;
                                                                                    }
                                                                                    break;
                                                                                case 4:
                                                                                    if ((bArr[4] & 255) < 2 && this.f11394a.v0().S4().size() == 0) {
                                                                                        for (int i105 = 1; i105 < (bArr[4] & 255); i105++) {
                                                                                            this.f11394a.v0().S4().add(new d6.a(d6.a.b.b(bArr[i105 + 5])));
                                                                                        }
                                                                                        handler = this.f11395b;
                                                                                        i11 = 129;
                                                                                        break;
                                                                                    }
                                                                                    break;
                                                                                case 5:
                                                                                case 6:
                                                                                    if ((bArr[4] & 255) >= 2) {
                                                                                        k6.a aVarV3 = this.f11394a.v0();
                                                                                        if (bArr[6] == 0) {
                                                                                            z10 = false;
                                                                                        } else {
                                                                                            z10 = true;
                                                                                        }
                                                                                        aVarV3.i9(z10);
                                                                                        handler = this.f11395b;
                                                                                        i11 = 128;
                                                                                    }
                                                                                    break;
                                                                                case 7:
                                                                                case 8:
                                                                                    if ((bArr[4] & 255) >= 2) {
                                                                                        this.f11394a.v0().Pd(bArr[6] & 255);
                                                                                        handler = this.f11395b;
                                                                                        i11 = 128;
                                                                                    }
                                                                                    break;
                                                                                case 9:
                                                                                case 10:
                                                                                    if ((bArr[4] & 255) >= 2) {
                                                                                        this.f11394a.v0().Qd(bArr[6] & 255);
                                                                                        handler = this.f11395b;
                                                                                        i11 = 128;
                                                                                    }
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            char c17 = bArr[6];
                                                                            if (c17 == 0) {
                                                                                this.f11394a.v0().Fc(bArr[8] & 255);
                                                                                handler = this.f11395b;
                                                                                i11 = 118;
                                                                            } else if (c17 == 1) {
                                                                                this.f11394a.v0().Hc(bArr[9] & 255);
                                                                                this.f11394a.v0().Gc(bArr[10] & 255);
                                                                                this.f11394a.v0().Ec(bArr[11] & 255);
                                                                                handler = this.f11395b;
                                                                                i11 = 121;
                                                                            } else if (c17 == 3) {
                                                                                this.f11394a.v0().Fc(bArr[7] & 255);
                                                                                handler = this.f11395b;
                                                                                i11 = 120;
                                                                            } else if (c17 == 5) {
                                                                                this.f11394a.v0().Hc(bArr[9] & 255);
                                                                                this.f11394a.v0().Gc(bArr[10] & 255);
                                                                                this.f11394a.v0().Ec(bArr[11] & 255);
                                                                                handler = this.f11395b;
                                                                                i11 = 119;
                                                                            }
                                                                        }
                                                                        messageObtainMessage = handler.obtainMessage(i11);
                                                                        break;
                                                                    case 'r':
                                                                        int i106 = bArr[4];
                                                                        if ((i106 & 255) >= 1) {
                                                                            byte[] bArr4 = new byte[i106];
                                                                            System.arraycopy(bArr, 5, bArr4, 0, i106);
                                                                            this.f11394a.v0().S8(new String(bArr4, StandardCharsets.UTF_8));
                                                                            handler = this.f11395b;
                                                                            i11 = 63;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                        }
                                                                        break;
                                                                    case 's':
                                                                        if ((bArr[4] & 255) >= 2 && (cVarP9 = this.f11394a.v0().P4(bArr[5])) != null) {
                                                                            boolean zL = cVarP9.l();
                                                                            cVarP9.p(bArr[6] == 1);
                                                                            this.f11395b.sendMessage(this.f11395b.obtainMessage(112));
                                                                            if (this.f11394a.v0().G4() > 0 && this.f11394a.v0().s7() && zL != cVarP9.l()) {
                                                                                this.f11394a.v0().qc(true);
                                                                                aVarT0 = this.f11394a.t0();
                                                                                lVarTimer = ub.l.timer(300L, TimeUnit.MILLISECONDS);
                                                                                fVar = new ac.f() { // from class: g6.j
                                                                                    @Override // ac.f
                                                                                    public final void a(Object obj) {
                                                                                        this.f11390a.S((Long) obj);
                                                                                    }
                                                                                };
                                                                                aVarT0.c(lVarTimer.subscribe(fVar));
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                    case 't':
                                                                        switch (f.f11425f[d6.a.EnumC0150a.b(bArr[5]).ordinal()]) {
                                                                            case 1:
                                                                            case 2:
                                                                            case 3:
                                                                                if ((bArr[4] & 255) >= 2) {
                                                                                    this.f11394a.v0().Ad(d6.a.b.b(bArr[6]));
                                                                                    handler = this.f11395b;
                                                                                    i11 = 128;
                                                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                                                }
                                                                                break;
                                                                            case 4:
                                                                                if ((bArr[4] & 255) < 2) {
                                                                                }
                                                                                break;
                                                                            case 5:
                                                                            case 6:
                                                                                if ((bArr[4] & 255) >= 2) {
                                                                                    k6.a aVarV4 = this.f11394a.v0();
                                                                                    if (bArr[6] == 0) {
                                                                                        z10 = false;
                                                                                    } else {
                                                                                        z10 = true;
                                                                                    }
                                                                                    aVarV4.i9(z10);
                                                                                    handler = this.f11395b;
                                                                                    i11 = 128;
                                                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                                                }
                                                                                break;
                                                                            case 7:
                                                                            case 8:
                                                                                if ((bArr[4] & 255) >= 2) {
                                                                                    this.f11394a.v0().Pd(bArr[6] & 255);
                                                                                    handler = this.f11395b;
                                                                                    i11 = 128;
                                                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                                                }
                                                                                break;
                                                                            case 9:
                                                                            case 10:
                                                                                if ((bArr[4] & 255) >= 2) {
                                                                                    this.f11394a.v0().Qd(bArr[6] & 255);
                                                                                    handler = this.f11395b;
                                                                                    i11 = 128;
                                                                                    messageObtainMessage = handler.obtainMessage(i11);
                                                                                }
                                                                                break;
                                                                        }
                                                                        break;
                                                                    case 'u':
                                                                        int i107 = f.f11427h[b6.a.b(bArr[5]).ordinal()];
                                                                        if (i107 != 1) {
                                                                            if (i107 != 2) {
                                                                                if (i107 != 3) {
                                                                                    if (i107 != 4) {
                                                                                        if (i107 == 5 && (bArr[4] & 255) == 3) {
                                                                                            String strValueOf = String.valueOf(bArr[6]);
                                                                                            String strValueOf2 = String.valueOf(bArr[7]);
                                                                                            this.f11394a.v0().wa("W, " + strValueOf2 + ":" + strValueOf);
                                                                                            this.f11394a.v0().ya(Integer.parseInt(strValueOf));
                                                                                            this.f11394a.v0().xa(Integer.parseInt(strValueOf2));
                                                                                        }
                                                                                    } else if ((bArr[4] & 255) >= 2) {
                                                                                        this.f11394a.v0().Ba(b6.d.b(bArr[6]));
                                                                                    }
                                                                                    break;
                                                                                } else {
                                                                                    char c18 = bArr[6];
                                                                                    if (c18 == 1 && bArr[7] == 0) {
                                                                                        handler = this.f11395b;
                                                                                        i11 = 134;
                                                                                    } else if (c18 == 1 && bArr[7] == 1) {
                                                                                        handler = this.f11395b;
                                                                                        i11 = 135;
                                                                                    }
                                                                                }
                                                                            } else if ((bArr[4] & 255) >= 2) {
                                                                                int i108 = f.f11426g[b6.c.b(bArr[6]).ordinal()];
                                                                                if (i108 == 1) {
                                                                                    if ((bArr[4] & 255) >= 3) {
                                                                                        this.f11394a.v0().f2().clear();
                                                                                        this.f11394a.v0().Aa(bArr[7] & 255);
                                                                                    }
                                                                                    break;
                                                                                } else if (i108 == 2) {
                                                                                    if ((bArr[4] & 255) >= 3) {
                                                                                        com.lge.media.lgxboom.home.additionalitem.dotanimation.a aVar = new com.lge.media.lgxboom.home.additionalitem.dotanimation.a();
                                                                                        int i109 = bArr[7];
                                                                                        if ((i109 & 255) != 0) {
                                                                                            int i110 = i109 & 255;
                                                                                            int i111 = i109 & 255;
                                                                                            if (i110 < 0) {
                                                                                                i111 += 256;
                                                                                            }
                                                                                            aVar.f0(i111);
                                                                                            aVar.M(bArr[8] == 1);
                                                                                            aVar.Q(bArr[8] == 2);
                                                                                            if (aVar.D()) {
                                                                                                aVar.Y(bArr[9] & 255);
                                                                                                aVar.b0(bArr[10] & 255);
                                                                                                aVar.L(false);
                                                                                                aVar.R(bArr[12] & 255);
                                                                                                int i112 = bArr[13] & 255;
                                                                                                int iD2 = this.f11394a.v0().d2();
                                                                                                Iterator it2 = this.f11394a.v0().f2().iterator();
                                                                                                while (true) {
                                                                                                    if (it2.hasNext()) {
                                                                                                        com.lge.media.lgxboom.home.additionalitem.dotanimation.a aVar2 = (com.lge.media.lgxboom.home.additionalitem.dotanimation.a) it2.next();
                                                                                                        if (aVar2.x() == aVar.x()) {
                                                                                                            int i113 = 0;
                                                                                                            int i114 = 0;
                                                                                                            while (i113 < iD2) {
                                                                                                                aVar2.h()[i112 - 1][i113] = Color.rgb(bArr[i114 + 16] & 255, bArr[i114 + 15] & 255, bArr[i114 + 14] & 255);
                                                                                                                i113++;
                                                                                                                i114 += 3;
                                                                                                            }
                                                                                                        }
                                                                                                    } else {
                                                                                                        aVar.P((int[][]) Array.newInstance((Class<?>) Integer.TYPE, this.f11394a.v0().c2(), this.f11394a.v0().d2()));
                                                                                                        int i115 = 0;
                                                                                                        int i116 = 0;
                                                                                                        while (i115 < iD2) {
                                                                                                            aVar.h()[i112 - 1][i115] = Color.rgb(bArr[i116 + 16] & 255, bArr[i116 + 15] & 255, bArr[i116 + 14] & 255);
                                                                                                            i115++;
                                                                                                            i116 += 3;
                                                                                                        }
                                                                                                        aVar.h()[this.f11394a.v0().c2() - 1][0] = 1000000000;
                                                                                                    }
                                                                                                }
                                                                                            } else if (!aVar.C()) {
                                                                                                aVar.Y(bArr[9] & 255);
                                                                                                aVar.b0(bArr[10] & 255);
                                                                                                aVar.W(Color.rgb(bArr[11] & 255, bArr[12] & 255, bArr[13] & 255));
                                                                                                aVar.L((bArr[14] & 255) == 1);
                                                                                                aVar.X(bArr[15] & 255);
                                                                                                String str2 = HttpUrl.FRAGMENT_ENCODE_SET;
                                                                                                for (int i117 = 0; i117 < (bArr[15] & 255); i117 += 2) {
                                                                                                    String str3 = com.lge.media.lgxboom.home.additionalitem.dotanimation.b.f8936s[((bArr[i117 + 17] & 255) << 8) + (bArr[i117 + 16] & 255)];
                                                                                                    if (str3 != "0") {
                                                                                                        int i118 = Integer.parseInt(str3.substring(2), 16);
                                                                                                        StringBuilder sb2 = new StringBuilder();
                                                                                                        if (Character.isBmpCodePoint(i118)) {
                                                                                                            cLowSurrogate = (char) i118;
                                                                                                        } else {
                                                                                                            sb2.append(Character.highSurrogate(i118));
                                                                                                            cLowSurrogate = Character.lowSurrogate(i118);
                                                                                                        }
                                                                                                        sb2.append(cLowSurrogate);
                                                                                                        str2 = str2 + sb2.toString();
                                                                                                    }
                                                                                                }
                                                                                                aVar.c0(str2);
                                                                                            } else if (com.lge.media.lgxboom.home.additionalitem.dotanimation.b.c.b(bArr[7]) != null && (i21 = bArr[7]) < com.lge.media.lgxboom.home.additionalitem.dotanimation.b.f8927j) {
                                                                                                aVar.N(com.lge.media.lgxboom.home.additionalitem.dotanimation.b.c.b(i21));
                                                                                            }
                                                                                            if (this.f11394a.v0().X4(39)) {
                                                                                                aVar.a0((bArr[bArr.length - 1] & 255) == 1);
                                                                                            }
                                                                                            if (!M(aVar)) {
                                                                                                this.f11394a.v0().f2().add(aVar);
                                                                                            }
                                                                                            if (this.f11394a.v0().g2() - 1 == this.f11394a.v0().f2().size()) {
                                                                                                com.lge.media.lgxboom.home.additionalitem.dotanimation.a aVar3 = (com.lge.media.lgxboom.home.additionalitem.dotanimation.a) this.f11394a.v0().f2().get(this.f11394a.v0().f2().size() - 1);
                                                                                                int iC2 = this.f11394a.v0().c2() - 1;
                                                                                                if (!aVar3.D() || aVar3.h()[iC2][0] != 1000000000) {
                                                                                                    this.f11404k.a(new g6.c.a(this.f11394a.v0().y1(), 117, 2, new byte[]{b6.a.DOT_ANIMATION_LIST_INFO.c(), b6.c.TOTAL_FAVORITE_LIST.c()}));
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                } else if (i108 != 3) {
                                                                                    if (i108 != 4) {
                                                                                        if (i108 == 5 && (bArr[4] & 255) >= 3) {
                                                                                            this.f11394a.v0().za(bArr[7] & 255);
                                                                                        }
                                                                                        break;
                                                                                    } else if ((bArr[4] & 255) >= 3) {
                                                                                        if (b6.b.SUCCESS.b() == bArr[7]) {
                                                                                            handler = this.f11395b;
                                                                                            i11 = 142;
                                                                                        } else {
                                                                                            handler = this.f11395b;
                                                                                            i11 = 132;
                                                                                        }
                                                                                    }
                                                                                } else if ((bArr[4] & 255) < 3 || bArr[7] != 2) {
                                                                                    handler = this.f11395b;
                                                                                    i11 = 133;
                                                                                } else {
                                                                                    int i119 = bArr[8] & 255;
                                                                                    int[] iArr = new int[i119];
                                                                                    this.f11394a.v0().e2().clear();
                                                                                    this.f11394a.v0().i2().clear();
                                                                                    for (int i120 = 0; i120 < i119; i120++) {
                                                                                        int i121 = bArr[i120 + 9];
                                                                                        if (i121 < 0) {
                                                                                            i121 += 256;
                                                                                        }
                                                                                        iArr[i120] = i121;
                                                                                    }
                                                                                    int size = this.f11394a.v0().f2().size();
                                                                                    for (int i122 = 0; i122 < size; i122++) {
                                                                                        com.lge.media.lgxboom.home.additionalitem.dotanimation.a aVar4 = (com.lge.media.lgxboom.home.additionalitem.dotanimation.a) this.f11394a.v0().f2().get(i122);
                                                                                        int i123 = 0;
                                                                                        while (true) {
                                                                                            if (i123 >= i119) {
                                                                                                z11 = false;
                                                                                            } else if (aVar4.x() == iArr[i123]) {
                                                                                                this.f11394a.getSharedPreferences("shared_prefs", 0).edit().putBoolean("DotAnimationNewBadge" + aVar4.x(), true).apply();
                                                                                                z11 = true;
                                                                                            } else {
                                                                                                i123++;
                                                                                            }
                                                                                        }
                                                                                        aVar4.S(z11);
                                                                                        if (z11) {
                                                                                            Iterator it3 = this.f11394a.v0().e2().iterator();
                                                                                            do {
                                                                                                if (!it3.hasNext()) {
                                                                                                    listI2 = this.f11394a.v0().e2();
                                                                                                    listI2.add(aVar4);
                                                                                                }
                                                                                            } while (((com.lge.media.lgxboom.home.additionalitem.dotanimation.a) it3.next()).x() != aVar4.x());
                                                                                        } else {
                                                                                            Iterator it4 = this.f11394a.v0().i2().iterator();
                                                                                            do {
                                                                                                if (!it4.hasNext()) {
                                                                                                    listI2 = this.f11394a.v0().i2();
                                                                                                    listI2.add(aVar4);
                                                                                                }
                                                                                            } while (((com.lge.media.lgxboom.home.additionalitem.dotanimation.a) it4.next()).x() != aVar4.x());
                                                                                        }
                                                                                        break;
                                                                                    }
                                                                                    ArrayList<com.lge.media.lgxboom.home.additionalitem.dotanimation.a> arrayList = new ArrayList();
                                                                                    arrayList.addAll(this.f11394a.v0().e2());
                                                                                    for (int i124 = 0; i124 < i119; i124++) {
                                                                                        for (com.lge.media.lgxboom.home.additionalitem.dotanimation.a aVar5 : arrayList) {
                                                                                            if (aVar5.x() == iArr[i124] && i124 >= 0 && i124 < this.f11394a.v0().e2().size()) {
                                                                                                this.f11394a.v0().e2().set(i124, aVar5);
                                                                                            }
                                                                                            break;
                                                                                        }
                                                                                    }
                                                                                    com.lge.media.lgxboom.home.additionalitem.dotanimation.b.b();
                                                                                    handler = this.f11395b;
                                                                                    i11 = 131;
                                                                                }
                                                                            }
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                        } else if ((bArr[4] & 255) >= 2) {
                                                                            this.f11394a.v0().va(bArr[6] & 255);
                                                                            for (com.lge.media.lgxboom.home.additionalitem.dotanimation.a aVar6 : this.f11394a.v0().e2()) {
                                                                                if (aVar6.x() == this.f11394a.v0().a2()) {
                                                                                    s8.b.f19519a.a(this.f11394a.m0(), aVar6.C() ? aVar6.x() >= com.lge.media.lgxboom.home.additionalitem.dotanimation.b.f8927j ? s8.d.DEV_DOT_DOWNLOAD : s8.d.DEV_DOT_PRESET : aVar6.D() ? s8.d.DEV_DOT_IMAGE : s8.d.DEV_DOT_TEXT);
                                                                                    s8.b bVar8 = s8.b.f19519a;
                                                                                    Context contextM1 = this.f11394a.m0();
                                                                                    if (this.f11394a.v0().a2() != 0) {
                                                                                        dVar3 = s8.d.DEV_DOT_ON;
                                                                                    } else {
                                                                                        dVar3 = s8.d.DEV_DOT_OFF;
                                                                                    }
                                                                                    bVar8.a(contextM1, dVar3);
                                                                                }
                                                                            }
                                                                            s8.b bVar9 = s8.b.f19519a;
                                                                            Context contextM2 = this.f11394a.m0();
                                                                            if (this.f11394a.v0().a2() != 0) {
                                                                                dVar3 = s8.d.DEV_DOT_ON;
                                                                            } else {
                                                                                dVar3 = s8.d.DEV_DOT_OFF;
                                                                            }
                                                                            bVar9.a(contextM2, dVar3);
                                                                        }
                                                                        handler = this.f11395b;
                                                                        i11 = 130;
                                                                        messageObtainMessage = handler.obtainMessage(i11);
                                                                        break;
                                                                    case 'v':
                                                                        int i125 = f.f11428i[e6.a.c(bArr[5]).ordinal()];
                                                                        if (i125 != 1) {
                                                                            if (i125 != 2) {
                                                                                if (i125 != 3) {
                                                                                    if (i125 != 4) {
                                                                                        if (i125 == 5 && (bArr[4] & 255) >= 2) {
                                                                                            this.f11394a.v0().Ac(bArr[6] == 1);
                                                                                        }
                                                                                    } else if ((bArr[4] & 255) >= 2) {
                                                                                        this.f11394a.v0().Bc(e6.b.b(bArr[6]) == e6.b.SEQUENTIAL);
                                                                                        this.f11394a.v0().Cc(e6.b.b(bArr[6]) == e6.b.SHUFFLE);
                                                                                    }
                                                                                } else if ((bArr[4] & 255) >= 2) {
                                                                                    this.f11394a.v0().Y5().clear();
                                                                                    for (int i126 = 0; i126 < this.f11394a.v0().Z5(); i126++) {
                                                                                        this.f11394a.v0().Y5().add(r.a.b(bArr[i126 + 6]));
                                                                                    }
                                                                                }
                                                                                handler = this.f11395b;
                                                                                i11 = 138;
                                                                            } else {
                                                                                char c19 = bArr[4];
                                                                                if ((c19 & 255) >= 2) {
                                                                                    int i127 = c19 & 255;
                                                                                    char c20 = i127 == 6 ? '\n' : i127 == 9 ? '\r' : (char) 16;
                                                                                    if (i127 == 6 || i127 == 9 || i127 == 12) {
                                                                                        this.f11394a.v0().X5().d().clear();
                                                                                        this.f11394a.v0().X5().g(x7.c.b.c(bArr[6]));
                                                                                        this.f11394a.v0().X5().d().add(0, new c6.a(bArr[7] & 255, bArr[8] & 255, bArr[9] & 255));
                                                                                        if (i127 >= 9) {
                                                                                            i23 = 12;
                                                                                            this.f11394a.v0().X5().d().add(1, new c6.a(bArr[10] & 255, bArr[11] & 255, bArr[12] & 255));
                                                                                        } else {
                                                                                            i23 = 12;
                                                                                        }
                                                                                        if (i127 >= i23) {
                                                                                            this.f11394a.v0().X5().d().add(2, new c6.a(bArr[13] & 255, bArr[14] & 255, 255 & bArr[15]));
                                                                                        }
                                                                                        this.f11394a.v0().X5().f(bArr[c20] == 1);
                                                                                    }
                                                                                }
                                                                            }
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                        } else if ((bArr[4] & 255) >= 2) {
                                                                            this.f11394a.v0().Bd(r.a.b(bArr[6]));
                                                                            char c21 = bArr[4];
                                                                            if ((c21 & 255) >= 3) {
                                                                                int i128 = c21 & 255;
                                                                                char c22 = i128 == 7 ? (char) 11 : i128 == 10 ? (char) 14 : (char) 17;
                                                                                if (i128 == 7 || i128 == 10 || i128 == 13) {
                                                                                    this.f11394a.v0().X5().d().clear();
                                                                                    this.f11394a.v0().X5().g(x7.c.b.c(bArr[7]));
                                                                                    this.f11394a.v0().X5().d().add(0, new c6.a(bArr[8] & 255, bArr[9] & 255, bArr[10] & 255));
                                                                                    if (i128 >= 10) {
                                                                                        i22 = 13;
                                                                                        this.f11394a.v0().X5().d().add(1, new c6.a(bArr[11] & 255, bArr[12] & 255, bArr[13] & 255));
                                                                                    } else {
                                                                                        i22 = 13;
                                                                                    }
                                                                                    if (i128 >= i22) {
                                                                                        this.f11394a.v0().X5().d().add(2, new c6.a(bArr[14] & 255, bArr[15] & 255, 255 & bArr[16]));
                                                                                    }
                                                                                    this.f11394a.v0().X5().f(bArr[c22] == 1);
                                                                                    this.f11395b.sendMessage(this.f11395b.obtainMessage(137));
                                                                                }
                                                                            }
                                                                        }
                                                                        handler = this.f11395b;
                                                                        i11 = 137;
                                                                        messageObtainMessage = handler.obtainMessage(i11);
                                                                        break;
                                                                    case 'w':
                                                                        if ((bArr[4] & 255) == 6) {
                                                                            this.f11394a.v0().rb(bArr[5] == 1);
                                                                            this.f11394a.v0().dc(bArr[6] == 1);
                                                                            this.f11394a.v0().Ha(bArr[7] == 1);
                                                                            this.f11394a.v0().of(bArr[8] == 1);
                                                                            this.f11394a.v0().mf(bArr[9] == 1);
                                                                            this.f11394a.v0().sb(bArr[10] == 1);
                                                                            messageObtainMessage = this.f11395b.obtainMessage(105);
                                                                        }
                                                                        break;
                                                                    case 'x':
                                                                        if ((bArr[4] & 255) == 4) {
                                                                            this.f11394a.v0().qa(bArr[5] == 1);
                                                                            this.f11394a.v0().na(bArr[6] == 1);
                                                                            this.f11394a.v0().ra(bArr[7] == 1);
                                                                            this.f11394a.v0().ua(bArr[8] == 1);
                                                                            messageObtainMessage = this.f11395b.obtainMessage(73);
                                                                        }
                                                                        break;
                                                                    case 'y':
                                                                        if ((bArr[4] & 255) >= 2 && bArr.length >= 7) {
                                                                            this.f11394a.v0().jb(bArr[5]);
                                                                            this.f11394a.v0().hb(bArr[6]);
                                                                            bVar = s8.b.f19519a;
                                                                            applicationContext = this.f11394a.getApplicationContext();
                                                                            dVar = s8.d.DEV_KARAOKE_GUITAR_VOL;
                                                                            iB3 = this.f11394a.v0().I2();
                                                                            strC = String.valueOf(iB3);
                                                                            bVar.b(applicationContext, dVar, strC);
                                                                            messageObtainMessage = this.f11395b.obtainMessage(105);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case 'z':
                                                                        if ((bArr[4] & 255) == 1) {
                                                                            this.f11394a.v0().Gb(bArr[5] == 1);
                                                                            handler = this.f11395b;
                                                                            i11 = 141;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                        }
                                                                        break;
                                                                    case '{':
                                                                        if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                                                            this.f11394a.v0().ib(bArr[5] == 1);
                                                                            messageObtainMessage = this.f11395b.obtainMessage(105);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case '|':
                                                                        if ((bArr[4] & 255) == 0) {
                                                                            handler = this.f11395b;
                                                                            i11 = 207;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                        }
                                                                        break;
                                                                    case '}':
                                                                        if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                                                            this.f11394a.v0().Rd(bArr[5] == 1);
                                                                            handler = this.f11395b;
                                                                            i11 = 144;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case WebSocketProtocol.PAYLOAD_SHORT /* 126 */:
                                                                        if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                                                            this.f11394a.v0().Df(bArr[5] == 1);
                                                                            handler = this.f11395b;
                                                                            i11 = 143;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                            break;
                                                                        }
                                                                        break;
                                                                    case 127:
                                                                        if ((bArr[4] & 255) == 1 && bArr.length == 6) {
                                                                            this.f11394a.v0().Ca(bArr[5] == 1);
                                                                            handler = this.f11395b;
                                                                            i11 = 145;
                                                                            messageObtainMessage = handler.obtainMessage(i11);
                                                                            break;
                                                                        }
                                                                        break;
                                                                }
                                                                break;
                                                        }
                                                        break;
                                                }
                                                break;
                                        }
                                        break;
                                }
                                break;
                        }
                        return;
                    }
                    if ((bArr[4] & 255) != 1 || bArr.length != 6) {
                        return;
                    } else {
                        this.f11394a.v0().Y8(bArr[5] == 1);
                    }
                    handler = this.f11395b;
                    i11 = 73;
                    messageObtainMessage = handler.obtainMessage(i11);
                } else {
                    if ((bArr[4] & 255) != 2 || bArr.length != 7) {
                        return;
                    }
                    this.f11394a.v0().xb(bArr[5] & 255);
                    this.f11394a.v0().pd(bArr[6] & 255);
                    if (this.f11394a.v0().x6()) {
                        return;
                    }
                    if (this.f11394a.v0().o7()) {
                        if (this.f11394a.v0().V0() != 255 && this.f11394a.v0().V0() == this.f11394a.v0().s4()) {
                            this.f11394a.v0().y9(255);
                            this.f11394a.v0().rc(false);
                            this.f11395b.sendMessage(this.f11395b.obtainMessage(73));
                        }
                        if (this.f11394a.v0().P0() == 255 || this.f11394a.v0().P0() != this.f11394a.v0().P2()) {
                            return;
                        }
                        this.f11394a.v0().s9(255);
                        this.f11394a.v0().rc(false);
                        handler = this.f11395b;
                        i11 = 73;
                        messageObtainMessage = handler.obtainMessage(i11);
                    }
                    i11 = 73;
                    handler = this.f11395b;
                    messageObtainMessage = handler.obtainMessage(i11);
                }
            } else {
                if ((bArr[4] & 255) != 5 || bArr.length != 10) {
                    return;
                }
                this.f11394a.v0().oa(bArr[5] & 255);
                this.f11394a.v0().pa(0, bArr[6] & 255);
                this.f11394a.v0().pa(1, bArr[7] & 255);
                this.f11394a.v0().pa(2, bArr[8] & 255);
                this.f11394a.v0().pa(3, bArr[9] & 255);
                if (this.f11394a.v0().O1(0) != null) {
                    this.f11394a.v0().O1(0).f17232d = this.f11394a.v0().S1(0);
                }
                if (this.f11394a.v0().O1(1) != null) {
                    this.f11394a.v0().O1(1).f17232d = this.f11394a.v0().S1(1);
                }
                if (this.f11394a.v0().O1(2) != null) {
                    this.f11394a.v0().O1(2).f17232d = this.f11394a.v0().S1(2);
                }
                if (this.f11394a.v0().O1(3) != null) {
                    this.f11394a.v0().O1(3).f17232d = this.f11394a.v0().S1(3);
                }
                if (this.f11394a.v0().x6()) {
                    return;
                }
                if (this.f11394a.v0().o7()) {
                    boolean z16 = false;
                    for (int i129 = 0; i129 < this.f11394a.v0().P1(); i129++) {
                        if (this.f11394a.v0().O1(i129) != null && this.f11394a.v0().O1(i129).f17233e == this.f11394a.v0().O1(i129).f17232d) {
                            this.f11394a.v0().O1(i129).f17233e = -128;
                            this.f11394a.v0().rc(false);
                            z16 = true;
                        }
                    }
                    if (!z16) {
                        return;
                    }
                    handler = this.f11395b;
                    i11 = 73;
                    messageObtainMessage = handler.obtainMessage(i11);
                }
                i11 = 73;
                handler = this.f11395b;
                messageObtainMessage = handler.obtainMessage(i11);
            }
        }
        this.f11395b.sendMessage(messageObtainMessage);
    }