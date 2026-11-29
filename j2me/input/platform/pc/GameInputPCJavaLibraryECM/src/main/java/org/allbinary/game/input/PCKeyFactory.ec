/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABKeyEventWrapper"
import "PCGameKey"
import "PositionStrings"
import "CommonPhoneStrings"
import "CommonSeps"
import "Input"

public class PCKeyFactory : JObject
{
public:
   ABKeyEventWrapper keyEventWrapper;
   PCGameKey UNKNOWN;
   PCGameKey ENTER;
   PCGameKey _A_;
   PCGameKey _B_;
   PCGameKey _C_;
   PCGameKey _D_;
   PCGameKey _E_;
   PCGameKey _F_;
   PCGameKey _G_;
   PCGameKey _H_;
   PCGameKey _I_;
   PCGameKey _J_;
   PCGameKey _K_;
   PCGameKey _L_;
   PCGameKey _M_;
   PCGameKey _N_;
   PCGameKey _O_;
   PCGameKey _P_;
   PCGameKey _Q_;
   PCGameKey _R_;
   PCGameKey _S_;
   PCGameKey _T_;
   PCGameKey _U_;
   PCGameKey _V_;
   PCGameKey _W_;
   PCGameKey _X_;
   PCGameKey _Y_;
   PCGameKey _Z_;
   PCGameKey a;
   PCGameKey b;
   PCGameKey c;
   PCGameKey d;
   PCGameKey e;
   PCGameKey f;
   PCGameKey g;
   PCGameKey h;
   PCGameKey i;
   PCGameKey j;
   PCGameKey k;
   PCGameKey l;
   PCGameKey m;
   PCGameKey n;
   PCGameKey o;
   PCGameKey p;
   PCGameKey q;
   PCGameKey r;
   PCGameKey s;
   PCGameKey t;
   PCGameKey u;
   PCGameKey v;
   PCGameKey w;
   PCGameKey x;
   PCGameKey y;
   PCGameKey z;
   PCGameKey ZERO;
   PCGameKey ONE;
   PCGameKey TWO;
   PCGameKey THREE;
   PCGameKey FOUR;
   PCGameKey FIVE;
   PCGameKey SIX;
   PCGameKey SEVEN;
   PCGameKey EIGHT;
   PCGameKey NINE;
   PCGameKey DPAD_UP;
   PCGameKey DPAD_DOWN;
   PCGameKey DPAD_LEFT;
   PCGameKey DPAD_RIGHT;
   PCGameKey DPAD_UP2;
   PCGameKey DPAD_DOWN2;
   PCGameKey DPAD_LEFT2;
   PCGameKey DPAD_RIGHT2;
   PCGameKey COMMA;
   PCGameKey SPACE;
   PCGameKey DEL;
   PCGameKey STAR;
   PCGameKey QUESTION;
   PCGameKey PERIOD;
   PCGameKey ESCAPE;
   PCGameKey BACK_SPACE;

   void jfields_PCKeyFactory()
   {
      PositionStrings jtemp1;
      PositionStrings jtemp2;
      CommonPhoneStrings jtemp3;
      CommonPhoneStrings jtemp4;
      CommonPhoneStrings jtemp5;
      CommonPhoneStrings jtemp6;
      CommonPhoneStrings jtemp7;
      CommonPhoneStrings jtemp8;
      CommonPhoneStrings jtemp9;
      CommonPhoneStrings jtemp10;
      CommonPhoneStrings jtemp11;
      CommonPhoneStrings jtemp12;
      CommonPhoneStrings jtemp13;
      CommonPhoneStrings jtemp14;
      CommonPhoneStrings jtemp15;
      CommonPhoneStrings jtemp16;
      CommonPhoneStrings jtemp17;
      CommonSeps jtemp18;
    this.keyEventWrapper = ABKeyEventWrapper_getInstance();
    this.UNKNOWN = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_UNDEFINED, JR_lit("UNKNOWN"));
    this.ENTER = (PCGameKey { }).jinit_PCGameKey_2(5, JR_lit("Enter"));
    this._A_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_A, JR_lit("A"));
    this._B_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_B, JR_lit("B"));
    this._C_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_C, JR_lit("C"));
    this._D_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_D, JR_lit("D"));
    this._E_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_E, JR_lit("E"));
    this._F_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_F, JR_lit("F"));
    this._G_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_G, JR_lit("G"));
    this._H_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_H, JR_lit("H"));
    this._I_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_I, JR_lit("I"));
    this._J_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_J, JR_lit("J"));
    this._K_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_K, JR_lit("K"));
    this._L_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_L, JR_lit("L"));
    this._M_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_M, JR_lit("M"));
    this._N_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_N, JR_lit("N"));
    this._O_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_O, JR_lit("O"));
    this._P_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_P, JR_lit("P"));
    this._Q_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_Q, JR_lit("Q"));
    this._R_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_R, JR_lit("R"));
    this._S_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_S, JR_lit("S"));
    this._T_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_T, JR_lit("T"));
    this._U_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_U, JR_lit("U"));
    this._V_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_V, JR_lit("V"));
    this._W_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_W, JR_lit("W"));
    this._X_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_X, JR_lit("X"));
    this._Y_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_Y, JR_lit("Y"));
    this._Z_ = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_Z, JR_lit("Z"));
    this.a = (PCGameKey { }).jinit_PCGameKey_2(97, JR_lit("a"));
    this.b = (PCGameKey { }).jinit_PCGameKey_2(98, JR_lit("b"));
    this.c = (PCGameKey { }).jinit_PCGameKey_2(99, JR_lit("c"));
    this.d = (PCGameKey { }).jinit_PCGameKey_2(100, JR_lit("d"));
    this.e = (PCGameKey { }).jinit_PCGameKey_2(101, JR_lit("e"));
    this.f = (PCGameKey { }).jinit_PCGameKey_2(102, JR_lit("f"));
    this.g = (PCGameKey { }).jinit_PCGameKey_2(103, JR_lit("g"));
    this.h = (PCGameKey { }).jinit_PCGameKey_2(104, JR_lit("h"));
    this.i = (PCGameKey { }).jinit_PCGameKey_2(105, JR_lit("i"));
    this.j = (PCGameKey { }).jinit_PCGameKey_2(106, JR_lit("j"));
    this.k = (PCGameKey { }).jinit_PCGameKey_2(107, JR_lit("k"));
    this.l = (PCGameKey { }).jinit_PCGameKey_2(108, JR_lit("l"));
    this.m = (PCGameKey { }).jinit_PCGameKey_2(109, JR_lit("m"));
    this.n = (PCGameKey { }).jinit_PCGameKey_2(110, JR_lit("n"));
    this.o = (PCGameKey { }).jinit_PCGameKey_2(111, JR_lit("o"));
    this.p = (PCGameKey { }).jinit_PCGameKey_2(112, JR_lit("p"));
    this.q = (PCGameKey { }).jinit_PCGameKey_2(113, JR_lit("q"));
    this.r = (PCGameKey { }).jinit_PCGameKey_2(114, JR_lit("r"));
    this.s = (PCGameKey { }).jinit_PCGameKey_2(115, JR_lit("s"));
    this.t = (PCGameKey { }).jinit_PCGameKey_2(116, JR_lit("t"));
    this.u = (PCGameKey { }).jinit_PCGameKey_2(117, JR_lit("u"));
    this.v = (PCGameKey { }).jinit_PCGameKey_2(118, JR_lit("v"));
    this.w = (PCGameKey { }).jinit_PCGameKey_2(119, JR_lit("w"));
    jtemp1 = PositionStrings_getInstance();
    this.x = (PCGameKey { }).jinit_PCGameKey_2(120, jtemp1.X);
    jtemp2 = PositionStrings_getInstance();
    this.y = (PCGameKey { }).jinit_PCGameKey_2(121, jtemp2.Y);
    this.z = (PCGameKey { }).jinit_PCGameKey_2(122, JR_lit("z"));
    jtemp3 = CommonPhoneStrings_getInstance();
    this.ZERO = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_0, jtemp3.ZERO);
    jtemp4 = CommonPhoneStrings_getInstance();
    this.ONE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_1, jtemp4.ONE);
    jtemp5 = CommonPhoneStrings_getInstance();
    this.TWO = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_2, jtemp5.TWO);
    jtemp6 = CommonPhoneStrings_getInstance();
    this.THREE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_3, jtemp6.THREE);
    jtemp7 = CommonPhoneStrings_getInstance();
    this.FOUR = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_4, jtemp7.FOUR);
    jtemp8 = CommonPhoneStrings_getInstance();
    this.FIVE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_5, jtemp8.FIVE);
    jtemp9 = CommonPhoneStrings_getInstance();
    this.SIX = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_6, jtemp9.SIX);
    jtemp10 = CommonPhoneStrings_getInstance();
    this.SEVEN = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_7, jtemp10.SEVEN);
    jtemp11 = CommonPhoneStrings_getInstance();
    this.EIGHT = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_8, jtemp11.EIGHT);
    jtemp12 = CommonPhoneStrings_getInstance();
    this.NINE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_9, jtemp12.NINE);
    jtemp13 = CommonPhoneStrings_getInstance();
    this.DPAD_UP = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_UP, jtemp13.UP);
    jtemp14 = CommonPhoneStrings_getInstance();
    this.DPAD_DOWN = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_DOWN, jtemp14.DOWN);
    jtemp15 = CommonPhoneStrings_getInstance();
    this.DPAD_LEFT = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_LEFT, jtemp15.LEFT);
    jtemp16 = CommonPhoneStrings_getInstance();
    this.DPAD_RIGHT = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_RIGHT, jtemp16.RIGHT);
    this.DPAD_UP2 = this.DPAD_UP;
    this.DPAD_DOWN2 = this.DPAD_DOWN;
    this.DPAD_LEFT2 = this.DPAD_LEFT;
    this.DPAD_RIGHT2 = this.DPAD_RIGHT;
    this.COMMA = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_COMMA, JR_lit("COMMA"));
    this.SPACE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_SPACE, JR_lit("SPACE"));
    this.DEL = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_DELETE, JR_lit("DEL"));
    jtemp17 = CommonPhoneStrings_getInstance();
    this.STAR = (PCGameKey { }).jinit_PCGameKey_2(42, jtemp17.STAR);
    this.QUESTION = (PCGameKey { }).jinit_PCGameKey_2(47, JR_lit("?"));
    jtemp18 = CommonSeps_getInstance();
    this.PERIOD = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_PERIOD, jtemp18.PERIOD);
    this.ESCAPE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_ESCAPE, JR_lit("Esc"));
    this.BACK_SPACE = (PCGameKey { }).jinit_PCGameKey_2(this.keyEventWrapper.VK_BACK_SPACE, JR_lit("Backspace"));
   }

   PCKeyFactory jinit_PCKeyFactory_0()
   {
      jinit_JObject_0();
      jfields_PCKeyFactory();
      return this;
   }
   virtual bool isSubmission(Input input)
   {
        if (input == this.ENTER) {
            return true;
        }
        return false;
   }
   virtual bool isDelete(Input input)
   {
        if (input == this.DEL) {
            return true;
        }
        return false;
   }
   virtual bool isBackSpace(Input input)
   {
        if (input == this.BACK_SPACE) {
            return true;
        }
        return false;
   }
   virtual bool isUp(Input input)
   {
        if (input == this.DPAD_UP || input == this.DPAD_UP2) {
            return true;
        }
        return false;
   }
   virtual bool isDown(Input input)
   {
        if (input == this.DPAD_DOWN || input == this.DPAD_DOWN2) {
            return true;
        }
        return false;
   }
   virtual bool isLeft(Input input)
   {
        if (input == this.DPAD_LEFT || input == this.DPAD_LEFT2) {
            return true;
        }
        return false;
   }
   virtual bool isRight(Input input)
   {
        if (input == this.DPAD_RIGHT || input == this.DPAD_RIGHT2) {
            return true;
        }
        return false;
   }
   virtual bool isEnter(Input input)
   {
        if (input == this.ENTER) {
            return true;
        }
        return false;
   }
};

PCKeyFactory PCKeyFactory_SINGLETON;

void PCKeyFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PCKeyFactory_SINGLETON = (PCKeyFactory { }).jinit_PCKeyFactory_0();
}

PCKeyFactory PCKeyFactory_getInstance()
{
        return (PCKeyFactory_jclinit(), PCKeyFactory_SINGLETON);
}


