// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ActivityFractureUtil"
import "LogUtil"
import "AndroidGameKey"
import "KeyEvent"
import "CommonPhoneStrings"
import "AbPathData"
import "CommonStrings"
import "Input"

public class AndroidKeyFactory : ActivityFractureUtil
{
public:
   LogUtil logUtil;
   AndroidGameKey UNKNOWN;
   AndroidGameKey KEYCODE_BUTTON_L1;
   AndroidGameKey KEYCODE_BUTTON_R1;
   AndroidGameKey KEYCODE_BUTTON_THUMBR;
   AndroidGameKey KEYCODE_BUTTON_THUMBL;
   AndroidGameKey KEYCODE_BUTTON_START;
   AndroidGameKey KEYCODE_BUTTON_MODE;
   AndroidGameKey KEYCODE_BUTTON_B;
   AndroidGameKey KEYCODE_BUTTON_A;
   AndroidGameKey KEYCODE_BUTTON_X;
   AndroidGameKey KEYCODE_BUTTON_Y;
   AndroidGameKey KEYCODE_BUTTON_L2;
   AndroidGameKey KEYCODE_BUTTON_R2;
   AndroidGameKey KEYCODE_BUTTON_SELECT;
   AndroidGameKey KEYCODE_BUTTON_C;
   AndroidGameKey KEYCODE_BUTTON_Z;
   AndroidGameKey KEYCODE_BUTTON_1;
   AndroidGameKey KEYCODE_BUTTON_10;
   AndroidGameKey KEYCODE_BUTTON_11;
   AndroidGameKey KEYCODE_BUTTON_12;
   AndroidGameKey KEYCODE_BUTTON_13;
   AndroidGameKey KEYCODE_BUTTON_14;
   AndroidGameKey KEYCODE_BUTTON_15;
   AndroidGameKey KEYCODE_BUTTON_16;
   AndroidGameKey KEYCODE_BUTTON_2;
   AndroidGameKey KEYCODE_BUTTON_3;
   AndroidGameKey KEYCODE_BUTTON_4;
   AndroidGameKey KEYCODE_BUTTON_5;
   AndroidGameKey KEYCODE_BUTTON_6;
   AndroidGameKey KEYCODE_BUTTON_7;
   AndroidGameKey KEYCODE_BUTTON_8;
   AndroidGameKey KEYCODE_BUTTON_9;
   AndroidGameKey SOFT_LEFT;
   AndroidGameKey SOFT_RIGHT;
   AndroidGameKey HOME;
   AndroidGameKey BACK;
   AndroidGameKey CALL;
   AndroidGameKey ENDCALL;
   AndroidGameKey ZERO;
   AndroidGameKey ONE;
   AndroidGameKey TWO;
   AndroidGameKey THREE;
   AndroidGameKey FOUR;
   AndroidGameKey FIVE;
   AndroidGameKey SIX;
   AndroidGameKey SEVEN;
   AndroidGameKey EIGHT;
   AndroidGameKey NINE;
   AndroidGameKey STAR;
   AndroidGameKey POUND;
   AndroidGameKey DPAD_UP;
   AndroidGameKey DPAD_DOWN;
   AndroidGameKey DPAD_LEFT;
   AndroidGameKey DPAD_RIGHT;
   AndroidGameKey DPAD_CENTER;
   AndroidGameKey VOLUME_UP;
   AndroidGameKey VOLUME_DOWN;
   AndroidGameKey POWER;
   AndroidGameKey CAMERA;
   AndroidGameKey CLEAR;
   AndroidGameKey A;
   AndroidGameKey B;
   AndroidGameKey C;
   AndroidGameKey D;
   AndroidGameKey E;
   AndroidGameKey F;
   AndroidGameKey G;
   AndroidGameKey H;
   AndroidGameKey I;
   AndroidGameKey J;
   AndroidGameKey K;
   AndroidGameKey L;
   AndroidGameKey M;
   AndroidGameKey N;
   AndroidGameKey O;
   AndroidGameKey P;
   AndroidGameKey Q;
   AndroidGameKey R;
   AndroidGameKey S;
   AndroidGameKey T;
   AndroidGameKey U;
   AndroidGameKey V;
   AndroidGameKey W;
   AndroidGameKey X;
   AndroidGameKey Y;
   AndroidGameKey Z;
   AndroidGameKey COMMA;
   AndroidGameKey PERIOD;
   AndroidGameKey ALT_LEFT;
   AndroidGameKey ALT_RIGHT;
   AndroidGameKey SHIFT_LEFT;
   AndroidGameKey SHIFT_RIGHT;
   AndroidGameKey TAB;
   AndroidGameKey SPACE;
   AndroidGameKey SYM;
   AndroidGameKey EXPLORER;
   AndroidGameKey ENVELOPE;
   AndroidGameKey ENTER;
   AndroidGameKey DEL;
   AndroidGameKey GRAVE;
   AndroidGameKey MINUS;
   AndroidGameKey EQUALS;
   AndroidGameKey LEFT_BRACKET;
   AndroidGameKey RIGHT_BRACKET;
   AndroidGameKey BACKSLASH;
   AndroidGameKey SEMICOLON;
   AndroidGameKey APOSTROPHE;
   AndroidGameKey SLASH;
   AndroidGameKey AT;
   AndroidGameKey NUM;
   AndroidGameKey HEADSETHOOK;
   AndroidGameKey FOCUS;
   AndroidGameKey PLUS;
   AndroidGameKey MENU;
   AndroidGameKey NOTIFICATION;
   AndroidGameKey SEARCH;

   void jfields_AndroidKeyFactory()
   {
      CommonPhoneStrings jtemp1;
      CommonPhoneStrings jtemp2;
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
      AbPathData jtemp13;
    this.logUtil = LogUtil_getInstance();
    this.UNKNOWN = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_UNKNOWN, JR_lit("UNKNOWN"));
    this.KEYCODE_BUTTON_L1 = this.UNKNOWN;
    this.KEYCODE_BUTTON_R1 = this.UNKNOWN;
    this.KEYCODE_BUTTON_THUMBR = this.UNKNOWN;
    this.KEYCODE_BUTTON_THUMBL = this.UNKNOWN;
    this.KEYCODE_BUTTON_START = this.UNKNOWN;
    this.KEYCODE_BUTTON_MODE = this.UNKNOWN;
    this.KEYCODE_BUTTON_B = this.UNKNOWN;
    this.KEYCODE_BUTTON_A = this.UNKNOWN;
    this.KEYCODE_BUTTON_X = this.UNKNOWN;
    this.KEYCODE_BUTTON_Y = this.UNKNOWN;
    this.KEYCODE_BUTTON_L2 = this.UNKNOWN;
    this.KEYCODE_BUTTON_R2 = this.UNKNOWN;
    this.KEYCODE_BUTTON_SELECT = this.UNKNOWN;
    this.KEYCODE_BUTTON_C = this.UNKNOWN;
    this.KEYCODE_BUTTON_Z = this.UNKNOWN;
    this.KEYCODE_BUTTON_1 = this.UNKNOWN;
    this.KEYCODE_BUTTON_10 = this.UNKNOWN;
    this.KEYCODE_BUTTON_11 = this.UNKNOWN;
    this.KEYCODE_BUTTON_12 = this.UNKNOWN;
    this.KEYCODE_BUTTON_13 = this.UNKNOWN;
    this.KEYCODE_BUTTON_14 = this.UNKNOWN;
    this.KEYCODE_BUTTON_15 = this.UNKNOWN;
    this.KEYCODE_BUTTON_16 = this.UNKNOWN;
    this.KEYCODE_BUTTON_2 = this.UNKNOWN;
    this.KEYCODE_BUTTON_3 = this.UNKNOWN;
    this.KEYCODE_BUTTON_4 = this.UNKNOWN;
    this.KEYCODE_BUTTON_5 = this.UNKNOWN;
    this.KEYCODE_BUTTON_6 = this.UNKNOWN;
    this.KEYCODE_BUTTON_7 = this.UNKNOWN;
    this.KEYCODE_BUTTON_8 = this.UNKNOWN;
    this.KEYCODE_BUTTON_9 = this.UNKNOWN;
    this.SOFT_LEFT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SOFT_LEFT, JR_lit("SOFT_LEFT"));
    this.SOFT_RIGHT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SOFT_RIGHT, JR_lit("SOFT_RIGHT"));
    this.HOME = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_HOME, JR_lit("HOME"));
    this.BACK = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BACK, JR_lit("BACK"));
    this.CALL = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_CALL, JR_lit("CALL"));
    this.ENDCALL = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_ENDCALL, JR_lit("ENDCALL"));
    jtemp1 = CommonPhoneStrings_getInstance();
    this.ZERO = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_0, jtemp1.ZERO);
    jtemp2 = CommonPhoneStrings_getInstance();
    this.ONE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_1, jtemp2.ONE);
    jtemp3 = CommonPhoneStrings_getInstance();
    this.TWO = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_2, jtemp3.TWO);
    jtemp4 = CommonPhoneStrings_getInstance();
    this.THREE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_3, jtemp4.THREE);
    jtemp5 = CommonPhoneStrings_getInstance();
    this.FOUR = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_4, jtemp5.FOUR);
    jtemp6 = CommonPhoneStrings_getInstance();
    this.FIVE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_5, jtemp6.FIVE);
    jtemp7 = CommonPhoneStrings_getInstance();
    this.SIX = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_6, jtemp7.SIX);
    jtemp8 = CommonPhoneStrings_getInstance();
    this.SEVEN = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_7, jtemp8.SEVEN);
    jtemp9 = CommonPhoneStrings_getInstance();
    this.EIGHT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_8, jtemp9.EIGHT);
    jtemp10 = CommonPhoneStrings_getInstance();
    this.NINE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_9, jtemp10.NINE);
    jtemp11 = CommonPhoneStrings_getInstance();
    this.STAR = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_STAR, jtemp11.STAR);
    jtemp12 = CommonPhoneStrings_getInstance();
    this.POUND = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_POUND, jtemp12.POUND);
    this.DPAD_UP = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_DPAD_UP, JR_lit("UP"));
    this.DPAD_DOWN = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_DPAD_DOWN, JR_lit("DOWN"));
    this.DPAD_LEFT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_DPAD_LEFT, JR_lit("LEFT"));
    this.DPAD_RIGHT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_DPAD_RIGHT, JR_lit("RIGHT"));
    this.DPAD_CENTER = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_DPAD_CENTER, JR_lit("CENTER"));
    this.VOLUME_UP = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_VOLUME_UP, JR_lit("VOLUME_UP"));
    this.VOLUME_DOWN = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_VOLUME_DOWN, JR_lit("VOLUME_DOWN"));
    this.POWER = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_POWER, JR_lit("POWER"));
    this.CAMERA = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_CAMERA, JR_lit("CAMERA"));
    this.CLEAR = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_CLEAR, JR_lit("CLEAR"));
    this.A = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_A, JR_lit("A"));
    this.B = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_B, JR_lit("B"));
    this.C = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_C, JR_lit("C"));
    this.D = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_D, JR_lit("D"));
    this.E = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_E, JR_lit("E"));
    this.F = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_F, JR_lit("F"));
    this.G = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_G, JR_lit("G"));
    this.H = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_H, JR_lit("H"));
    this.I = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_I, JR_lit("I"));
    this.J = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_J, JR_lit("J"));
    this.K = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_K, JR_lit("K"));
    this.L = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_L, JR_lit("L"));
    this.M = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_M, JR_lit("M"));
    this.N = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_N, JR_lit("N"));
    this.O = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_O, JR_lit("O"));
    this.P = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_P, JR_lit("P"));
    this.Q = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_Q, JR_lit("Q"));
    this.R = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_R, JR_lit("R"));
    this.S = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_S, JR_lit("S"));
    this.T = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_T, JR_lit("T"));
    this.U = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_U, JR_lit("U"));
    this.V = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_V, JR_lit("V"));
    this.W = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_W, JR_lit("W"));
    this.X = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_X, JR_lit("X"));
    this.Y = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_Y, JR_lit("Y"));
    this.Z = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_Z, JR_lit("Z"));
    this.COMMA = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_COMMA, JR_lit("COMMA"));
    jtemp13 = AbPathData_getInstance();
    this.PERIOD = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_PERIOD, jtemp13.EXTENSION_SEP);
    this.ALT_LEFT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_ALT_LEFT, JR_lit("ALT_LEFT"));
    this.ALT_RIGHT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_ALT_RIGHT, JR_lit("ALT_RIGHT"));
    this.SHIFT_LEFT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SHIFT_LEFT, JR_lit("SHIFT_LEFT"));
    this.SHIFT_RIGHT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SHIFT_RIGHT, JR_lit("SHIFT_RIGHT"));
    this.TAB = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_TAB, JR_lit("TAB"));
    this.SPACE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SPACE, JR_lit("SPACE"));
    this.SYM = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SYM, JR_lit("SYM"));
    this.EXPLORER = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_EXPLORER, JR_lit("EXPLORER"));
    this.ENVELOPE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_ENVELOPE, JR_lit("ENVELOPE"));
    this.ENTER = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_ENTER, JR_lit("ENTER"));
    this.DEL = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_DEL, JR_lit("DEL"));
    this.GRAVE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_GRAVE, JR_lit("GRAVE"));
    this.MINUS = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_MINUS, JR_lit("MINUS"));
    this.EQUALS = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_EQUALS, JR_lit("EQUALS"));
    this.LEFT_BRACKET = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_LEFT_BRACKET, JR_lit("LEFT_BRACKET"));
    this.RIGHT_BRACKET = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_RIGHT_BRACKET, JR_lit("RIGHT_BRACKET"));
    this.BACKSLASH = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BACKSLASH, JR_lit("BACKSLASH"));
    this.SEMICOLON = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SEMICOLON, JR_lit("SEMICOLON"));
    this.APOSTROPHE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_APOSTROPHE, JR_lit("APOSTROPHE"));
    this.SLASH = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SLASH, JR_lit("SLASH"));
    this.AT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_AT, JR_lit("AT"));
    this.NUM = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_NUM, JR_lit("NUM"));
    this.HEADSETHOOK = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_HEADSETHOOK, JR_lit("HEADSETHOOK"));
    this.FOCUS = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_FOCUS, JR_lit("FOCUS"));
    this.PLUS = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_PLUS, JR_lit("PLUS"));
    this.MENU = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_MENU, JR_lit("MENU"));
    this.NOTIFICATION = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_NOTIFICATION, JR_lit("NOTIFICATION"));
    this.SEARCH = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_SEARCH, JR_lit("SEARCH"));
   }

   AndroidKeyFactory jinit_AndroidKeyFactory_0()
   {
      jinit_ActivityFractureUtil_0();
      jfields_AndroidKeyFactory();
      return this;
   }
   virtual void init()
   {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(JR_lit("Start/End"), this, commonStrings.INIT);
   }
   virtual bool isSubmission(Input input)
   {
        if (input == this.ENTER) {
            return true;
        } else if (input == this.DPAD_CENTER) {
            return true;
        }
        return false;
   }
   virtual bool isDelete(Input input)
   {
        return false;
   }
   virtual bool isBackSpace(Input input)
   {
        if (input == this.DEL) {
            return true;
        }
        return false;
   }
   virtual bool isLeft(Input input)
   {
        if (input == this.DPAD_LEFT) {
            return true;
        }
        return false;
   }
   virtual bool isRight(Input input)
   {
        if (input == this.DPAD_RIGHT) {
            return true;
        }
        return false;
   }
   virtual bool isUp(Input input)
   {
        if (input == this.DPAD_UP) {
            return true;
        }
        return false;
   }
   virtual bool isDown(Input input)
   {
        if (input == this.DPAD_DOWN) {
            return true;
        }
        return false;
   }
   virtual bool isEnter(Input input)
   {
        if (input == this.DPAD_CENTER) {
            return true;
        } else if (input == this.ENTER) {
            return true;
        } else if (input == this.CALL) {
            return true;
        }
        return false;
   }
};


void AndroidKeyFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


