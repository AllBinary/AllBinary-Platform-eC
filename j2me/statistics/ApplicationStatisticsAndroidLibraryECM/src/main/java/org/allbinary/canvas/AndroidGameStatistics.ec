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
// package org.allbinary.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseGameStatistics"
import "BaseViewWrapper"
import "StringUtil"
import "ViewWrapper"
import "View"
import "StringMaker"

public class AndroidGameStatistics : BaseGameStatistics
{
public:
   BaseViewWrapper view;
   int64 totalOnDraws;
   JString * ANDROID_STRING_ARRAY;
   JString TOTAL_ONDRAWS;
   JString ONDRAWS_RATE;

   void jfields_AndroidGameStatistics()
   {
    this.view = (BaseViewWrapper_jclinit(), BaseViewWrapper_NULL_VIEW_WRAPPER);
    this.ANDROID_STRING_ARRAY = ((JString *) JR_newArray(sizeof(JString), 14));
    this.TOTAL_ONDRAWS = JR_lit(" Total onDraws: ");
    this.ONDRAWS_RATE = JR_lit(" onDraws(/10) Sec: ");
   }
   AndroidGameStatistics jinit_AndroidGameStatistics_0()
   {
      jinit_BaseGameStatistics_0();
      jfields_AndroidGameStatistics();
      {
        StringUtil stringUtil;
        stringUtil = StringUtil_getInstance();
        { int index; for (index = 0; index < JR_len(this.ANDROID_STRING_ARRAY); index++) {
            this.ANDROID_STRING_ARRAY[index] = stringUtil.EMPTY_STRING;
        } }
      }
      return this;
   }
   virtual void initView(View view)
   {
        BaseGameStatistics::init();
        this.view = (ViewWrapper { }).jinit_ViewWrapper_1(view);
        this.totalOnDraws = 0LL;
   }
   virtual void process()
   {
        this.view.postInvalidate();
   }
   virtual void nextOnDraw()
   {
        this.totalOnDraws++;
   }
   virtual JString * toStringArray()
   {
      TimeDelayHelper jtemp1;
        JString * stringArray;
        int64 totalTime;
        stringArray = BaseGameStatistics::toStringArray();
        { int index; for (index = 0; index < JR_len(stringArray); index++) {
            this.ANDROID_STRING_ARRAY[index] = stringArray[index];
        } }
        jtemp1 = this.getTimeDelayHelper();
        totalTime = jtemp1.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 10000LL);
        this.ANDROID_STRING_ARRAY[10] = this.TOTAL_ONDRAWS;
        this.ANDROID_STRING_ARRAY[11] = JR_ofLong(this.totalOnDraws);
        this.ANDROID_STRING_ARRAY[12] = this.ONDRAWS_RATE;
        this.ANDROID_STRING_ARRAY[13] = JR_ofLong(this.totalOnDraws / totalTime);
        return this.ANDROID_STRING_ARRAY;
   }
   virtual JString toString()
   {
      TimeDelayHelper jtemp2;
        int64 totalTime;
        jtemp2 = this.getTimeDelayHelper();
        totalTime = jtemp2.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 1000LL);
        if (totalTime > 0LL) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(BaseGameStatistics::toStringAt(totalTime));
            if (this.totalOnDraws > 0LL) {
                JString drawsOverTime;
                stringBuffer.append(this.TOTAL_ONDRAWS);
                stringBuffer.append(JR_ofLong(this.totalOnDraws));
                stringBuffer.append(this.ONDRAWS_RATE);
                drawsOverTime = JR_ofLong(this.totalOnDraws / totalTime);
                stringBuffer.append(drawsOverTime);
            }
            return stringBuffer.toString();
        } else {
            return this.NOT;
        }
   }
};


void AndroidGameStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


