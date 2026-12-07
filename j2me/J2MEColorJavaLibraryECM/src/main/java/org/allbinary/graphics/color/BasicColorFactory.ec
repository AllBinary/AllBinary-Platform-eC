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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicColor"
import "BasicColorUtil"
import "StringUtil"

public class BasicColorFactory : JObject
{
public:
   BasicColor NULL_COLOR;
   BasicColor TAN;
   BasicColor SKIN_PINK;
   BasicColor RED;
   BasicColor LIGHT_RED;
   BasicColor DARK_GREEN;
   BasicColor GREEN;
   BasicColor LIGHT_GREEN;
   BasicColor PURPLE;
   BasicColor BLUE;
   BasicColor LIGHT_BLUE;
   BasicColor VERY_LIGHT_BLUE;
   BasicColor PUCE;
   BasicColor AQUA;
   BasicColor YELLOW;
   BasicColor PINK;
   BasicColor BLACK;
   BasicColor GREY;
   BasicColor LIGHT_GREY;
   BasicColor DARK_GREY;
   BasicColor ORANGE;
   BasicColor BROWN;
   BasicColor WHITE;
   BasicColor TRANSPARENT_COLOR;
   BasicColor TRANSPARENT_GREY;
   BasicColor TRANSPARENT_BLACK;
   BasicColor TRANSPARENT_RED;
   BasicColor CLEAR_COLOR;
   BasicColor BORDER_COLOR;

   void jfields_BasicColorFactory()
   {
      BasicColorUtil jtemp5;
      BasicColorUtil jtemp6;
      BasicColorUtil jtemp7;
      BasicColorUtil jtemp8;
      BasicColorUtil jtemp9;
      BasicColorUtil jtemp10;
      BasicColorUtil jtemp11;
      BasicColorUtil jtemp12;
      StringUtil jtemp13;
      StringUtil jtemp14;
      StringUtil jtemp15;
      StringUtil jtemp16;
    this.NULL_COLOR = this.createInstanceARGB(255, 255, 255, 255, JR_lit("null color"));
    this.TAN = this.createInstance(0xE9D8B5);
    this.SKIN_PINK = this.createInstance(0xFDCECE);
    jtemp5 = BasicColorUtil_getInstance();
    this.RED = this.createInstanceAN(jtemp5.ALPHA, 0xFF0000, JR_lit("red"));
    jtemp6 = BasicColorUtil_getInstance();
    this.LIGHT_RED = this.createInstanceAN(jtemp6.ALPHA, 0xFFA0A0, JR_lit("light red"));
    this.DARK_GREEN = this.createInstance(0x00FF00);
    jtemp7 = BasicColorUtil_getInstance();
    this.GREEN = this.createInstanceAN(jtemp7.ALPHA, 0x00DD00, JR_lit("green"));
    this.LIGHT_GREEN = this.createInstance(0x007700);
    jtemp8 = BasicColorUtil_getInstance();
    this.PURPLE = this.createInstanceAN(jtemp8.ALPHA, 0x400040, JR_lit("purple"));
    jtemp9 = BasicColorUtil_getInstance();
    this.BLUE = this.createInstanceAN(jtemp9.ALPHA, 0x0000FF, JR_lit("blue"));
    this.LIGHT_BLUE = this.createInstance(0x00aaff);
    this.VERY_LIGHT_BLUE = this.createInstance(0x000033);
    this.PUCE = this.createInstance(0xFF00AA);
    this.AQUA = this.createInstance(0x00FFFF);
    jtemp10 = BasicColorUtil_getInstance();
    this.YELLOW = this.createInstanceAN(jtemp10.ALPHA, 0xFFFF00, JR_lit("yellow"));
    this.PINK = this.createInstance(0xFF00FF);
    jtemp11 = BasicColorUtil_getInstance();
    this.BLACK = this.createInstanceAN(jtemp11.ALPHA, 0x000000, JR_lit("black"));
    jtemp12 = BasicColorUtil_getInstance();
    this.GREY = this.createInstanceAN(jtemp12.ALPHA, 0xAAAAAA, JR_lit("grey"));
    this.LIGHT_GREY = this.createInstance(0xC0C0C0);
    this.DARK_GREY = this.createInstance(0x404040);
    this.ORANGE = this.createInstance(0xe07718);
    this.BROWN = this.createInstance(0x956B00);
    this.WHITE = this.createInstance(0xFFFFFF);
    jtemp13 = StringUtil_getInstance();
    this.TRANSPARENT_COLOR = this.createInstanceAN(0x00000000, 0x000000, jtemp13.EMPTY_STRING);
    jtemp14 = StringUtil_getInstance();
    this.TRANSPARENT_GREY = this.createInstanceAN(0x52000000, 0xECECEC, jtemp14.EMPTY_STRING);
    jtemp15 = StringUtil_getInstance();
    this.TRANSPARENT_BLACK = this.createInstanceAN(0x52000000, 0x000000, jtemp15.EMPTY_STRING);
    jtemp16 = StringUtil_getInstance();
    this.TRANSPARENT_RED = this.createInstanceAN(0x52000000, 0xFF0000, jtemp16.EMPTY_STRING);
    this.CLEAR_COLOR = this.BLACK;
    this.BORDER_COLOR = this.WHITE;
   }

   BasicColorFactory jinit_BasicColorFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicColorFactory();
      return this;
   }
   virtual BasicColor createInstance(int value)
   {
      BasicColorUtil jtemp1;
      StringUtil jtemp2;
        jtemp1 = BasicColorUtil_getInstance();
        jtemp2 = StringUtil_getInstance();
        return (BasicColor { }).jinit_BasicColor_3(jtemp1.ALPHA, value, jtemp2.EMPTY_STRING);
   }
   virtual BasicColor createInstanceA(int alphaValue, int value)
   {
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        return (BasicColor { }).jinit_BasicColor_3(alphaValue, value, jtemp3.EMPTY_STRING);
   }
   virtual BasicColor createInstanceAN(int alphaValue, int value, JString name)
   {
        return (BasicColor { }).jinit_BasicColor_3(alphaValue, value, name);
   }
   virtual BasicColor createInstanceARGB(int alphaValue, int r, int g, int b, JString name)
   {
      StringUtil jtemp4;
        int ALPHA_MASK;
        ALPHA_MASK = ((int32_t) 0xFF000000u);
        jtemp4 = StringUtil_getInstance();
        return (BasicColor { }).jinit_BasicColor_3(alphaValue, ((alphaValue << 24) & ALPHA_MASK) + ((r << 16) & 0x00FF0000) + ((g << 8) & 0x0000FF00) + (b & 0x000000FF), jtemp4.EMPTY_STRING);
   }
};

BasicColorFactory BasicColorFactory_instance;

void BasicColorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicColorFactory_instance = (BasicColorFactory { }).jinit_BasicColorFactory_0();
}

BasicColorFactory BasicColorFactory_getInstance()
{
        return (BasicColorFactory_jclinit(), BasicColorFactory_instance);
}


