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
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "CommonLabels"

public class CircularIndexUtil : JObject
{
public:
   int index;
   int lastIndex;
   int size;

   void jfields_CircularIndexUtil()
   {
    this.index = 0;
    this.lastIndex = 0;
    this.size = 0;
   }
   CircularIndexUtil jinit_CircularIndexUtil_2(int index, int size)
   {
      jinit_JObject_0();
      jfields_CircularIndexUtil();
      {
        this.setSize(size);
        this.setIndex(index);
      }
      return this;
   }
   virtual int next()
   {
        if (this.index >= this.lastIndex) {
            this.index = 0;
        } else {
            this.index++;
        }
        return this.index;
   }
   virtual int previous()
   {
        if (this.index < 1) {
            this.index = this.lastIndex;
        } else {
            this.index--;
        }
        return this.index;
   }
   virtual void setIndex(int index)
   {
        if (index > this.lastIndex) {
            return;
        }
        this.index = index;
   }
   virtual int getIndex()
   {
        return this.index;
   }
   virtual void setSize(int size)
   {
        this.size = size;
        this.lastIndex = size - 1;
        this.index = 0;
   }
   virtual int getSize()
   {
        return this.size;
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      CommonLabels jtemp8;
        jtemp8 = CommonLabels_getInstance();
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(jtemp8.INDEX_LABEL);
        jtemp5 = jtemp6.appendint(this.index);
        jtemp4 = jtemp5.append(JR_lit("lastIndex: "));
        jtemp3 = jtemp4.appendint(this.lastIndex);
        jtemp2 = jtemp3.append(JR_lit("size: "));
        jtemp1 = jtemp2.appendint(this.size);
        return jtemp1.toString();
   }
};

CircularIndexUtil CircularIndexUtil_NULL_CIRCULAR_INDEX_UTIL;

void CircularIndexUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CircularIndexUtil_NULL_CIRCULAR_INDEX_UTIL = (CircularIndexUtil { }).jinit_CircularIndexUtil_2(0, 0);
}

CircularIndexUtil CircularIndexUtil_createInstance(int max)
{
        return (CircularIndexUtil { }).jinit_CircularIndexUtil_2(0, max);
}

CircularIndexUtil CircularIndexUtil_createInstanceAt(int index, int max)
{
        return (CircularIndexUtil { }).jinit_CircularIndexUtil_2(index, max);
}


