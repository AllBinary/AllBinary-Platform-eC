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
import "BasicColorFactory"
import "StringUtil"

public class SmallBasicColorCacheFactory : JObject
{
public:
   int SIZE;
   int * INDEX_TO_COLOR;
   BasicColor * BASIC_COLOR_ARRAY;
   int colorIndex;

   void jfields_SmallBasicColorCacheFactory()
   {
    this.SIZE = 255;
    this.INDEX_TO_COLOR = ((int *) JR_newArray(sizeof(int), this.SIZE));
    this.BASIC_COLOR_ARRAY = ((BasicColor *) JR_newArray(sizeof(BasicColor), this.SIZE));
    this.colorIndex = 0;
   }
   SmallBasicColorCacheFactory jinit_SmallBasicColorCacheFactory_0()
   {
      jinit_JObject_0();
      jfields_SmallBasicColorCacheFactory();
      {
      }
      return this;
   }
   virtual void add(BasicColor basicDefaultColor)
   {
        this.BASIC_COLOR_ARRAY[JR_index((void *)(this.BASIC_COLOR_ARRAY), this.colorIndex)] = basicDefaultColor;
        this.INDEX_TO_COLOR[JR_index((void *)(this.INDEX_TO_COLOR), this.colorIndex)] = basicDefaultColor.intValue();
        this.colorIndex++;
   }
   virtual BasicColor getAndOrCreate(int colorAsInt)
   {
      BasicColorFactory jtemp1;
      StringUtil jtemp2;
        BasicColor basicColor;
        int ALPHA_MASK;
        basicColor = null;
        { int index; for (index = 0; index < this.SIZE; index++) {
            if (this.INDEX_TO_COLOR[JR_index((void *)(this.INDEX_TO_COLOR), index)] == colorAsInt) {
                return this.BASIC_COLOR_ARRAY[JR_index((void *)(this.BASIC_COLOR_ARRAY), index)];
            }
        } }
        ALPHA_MASK = ((int32_t) 0xFF000000u);
        jtemp2 = StringUtil_getInstance();
        jtemp1 = BasicColorFactory_getInstance();
        basicColor = jtemp1.createInstanceAN(colorAsInt & ALPHA_MASK, colorAsInt & 0x00FFFFFF, jtemp2.EMPTY_STRING);
        this.add(basicColor);
        return basicColor;
   }
};

SmallBasicColorCacheFactory SmallBasicColorCacheFactory_instance;

void SmallBasicColorCacheFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SmallBasicColorCacheFactory_instance = (SmallBasicColorCacheFactory { }).jinit_SmallBasicColorCacheFactory_0();
}

SmallBasicColorCacheFactory SmallBasicColorCacheFactory_getInstance()
{
        return (SmallBasicColorCacheFactory_jclinit(), SmallBasicColorCacheFactory_instance);
}


