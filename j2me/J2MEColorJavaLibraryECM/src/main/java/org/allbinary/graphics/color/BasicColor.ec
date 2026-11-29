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
import "BasicColorUtil"
import "StringMaker"

public class BasicColor : JObject
{
public:
   JString name;
   int value;
   float redComponent;
   float greenComponent;
   float blueComponent;
   float alphaComponent;
   short red;
   short green;
   short blue;
   short alpha;
   BasicColor jinit_BasicColor_3(int alphaValue, int value, JString name)
   {
      jinit_JObject_0();
      {
        int tempValue;
        BasicColorUtil basicColorUtil;
        int alphaInt;
        int redInt;
        int greenInt;
        int blueInt;
        this.name = name;
        tempValue = 0;
        basicColorUtil = BasicColorUtil_getInstance();
        if (basicColorUtil.isAlpha) {
            if (basicColorUtil.ffOpaque) {
                tempValue = alphaValue | value;
            } else {
                tempValue = 0x00000000 | value;
            }
        } else {
            tempValue = value;
        }
        alphaInt = ((tempValue >> 24) & 255);
        this.alpha = ((short) alphaInt);
        this.alphaComponent = (((float) alphaInt)) / 255.0f;
        redInt = ((tempValue >> 16) & 255);
        this.red = ((short) redInt);
        this.redComponent = (((float) redInt)) / 255.0f;
        greenInt = ((tempValue >> 8) & 255);
        this.green = ((short) greenInt);
        this.greenComponent = (((float) greenInt)) / 255.0f;
        blueInt = ((tempValue) & 255);
        this.blue = ((short) blueInt);
        this.blueComponent = (((float) blueInt)) / 255.0f;
        this.value = tempValue;
      }
      return this;
   }
   virtual int intValue()
   {
        return this.value;
   }
   virtual int toInt()
   {
        return this.value;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("BasicColor: "));
        stringBuffer.append(JR_lit("Alpha: "));
        stringBuffer.appendshort(this.alpha);
        stringBuffer.append(JR_lit(" Red: "));
        stringBuffer.appendshort(this.red);
        stringBuffer.append(JR_lit(" Green: "));
        stringBuffer.appendshort(this.green);
        stringBuffer.append(JR_lit(" Blue: "));
        stringBuffer.appendshort(this.blue);
        stringBuffer.append(JR_lit(" Value: "));
        stringBuffer.appendint(this.value);
        return stringBuffer.toString();
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual float getRedComponent()
   {
        return this.redComponent;
   }
   virtual float getGreenComponent()
   {
        return this.greenComponent;
   }
   virtual float getBlueComponent()
   {
        return this.blueComponent;
   }
   virtual float getAlphaComponent()
   {
        return this.alphaComponent;
   }
};


void BasicColor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


