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
import "TimeDelayHelper"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "ScaleFactorFactory"
import "StringUtil"
import "PrimitiveLongSingleton"
import "StringMaker"
import "CommonSeps"

public class BaseGameStatistics : JObject
{
public:
   TimeDelayHelper timeDelayHelper;
   TimeDelayHelper updateDelayHelper;
   int64 totalRefreshes;
   int64 totalFrames;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;
   int DEFAULT_SCALE_FACTOR;
   JString NOT;
   JString EMPTY_STRING;
   JString * STRING_ARRAY;
   uint16 SPACE_CHAR;
   uint16 PLUS_CHAR;
   uint16 X_CHAR;
   uint16 * * CHAR_ARRAY;
   PrimitiveLongSingleton primitiveLongSingleton;

   void jfields_BaseGameStatistics()
   {
      ScaleFactorFactory jtemp1;
      StringUtil jtemp2;
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(Integer_MAX_VALUE);
    this.updateDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(2000);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
    jtemp1 = ScaleFactorFactory_getInstance();
    this.DEFAULT_SCALE_FACTOR = jtemp1.DEFAULT_SCALE_FACTOR;
    this.NOT = JR_lit("Not enough Time to Calculate");
    jtemp2 = StringUtil_getInstance();
    this.EMPTY_STRING = jtemp2.EMPTY_STRING;
    this.STRING_ARRAY = ((JString *) JR_arrayOfRef(10, JR_lit(" Total Time: "), this.EMPTY_STRING, JR_lit(" Total Frames: "), this.EMPTY_STRING, JR_lit(" Frames/10 Sec: "), this.EMPTY_STRING, JR_lit(" Total Paints: "), this.EMPTY_STRING, JR_lit(" Paints/10 Sec: "), this.EMPTY_STRING));
    this.SPACE_CHAR = ((uint16) ' ');
    this.PLUS_CHAR = ((uint16) '+');
    this.X_CHAR = ((uint16) 'X');
    this.CHAR_ARRAY = ((uint16 * *) JR_arrayOfRef(4, ((uint16 *) JR_arrayOfInt(sizeof(uint16), 14, ((uint16) 'F'), ((uint16) 'r'), ((uint16) 'a'), ((uint16) 'm'), ((uint16) 'e'), ((uint16) 's'), ((uint16) '/'), ((uint16) '1'), ((uint16) '0'), ((uint16) ' '), ((uint16) 'S'), ((uint16) 'e'), ((uint16) 'c'), ((uint16) ':'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 2, ((uint16) 'X'), ((uint16) 'X'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 14, ((uint16) 'P'), ((uint16) 'a'), ((uint16) 'i'), ((uint16) 'n'), ((uint16) 't'), ((uint16) 's'), ((uint16) '/'), ((uint16) '1'), ((uint16) '0'), ((uint16) ' '), ((uint16) 'S'), ((uint16) 'e'), ((uint16) 'c'), ((uint16) ':'))), ((uint16 *) JR_arrayOfInt(sizeof(uint16), 2, ((uint16) 'X'), ((uint16) 'X')))));
    this.primitiveLongSingleton = PrimitiveLongSingleton_getInstance();
   }
   BaseGameStatistics jinit_BaseGameStatistics_0()
   {
      jinit_JObject_0();
      jfields_BaseGameStatistics();
      {
      }
      return this;
   }
   virtual void init()
   {
        this.timeDelayHelper.setStartTimeTNT();
        this.totalRefreshes = 0LL;
        this.totalFrames = 0LL;
   }
   virtual void add(JString string)
   {
   }
   virtual void process()
   {
   }
   virtual void nextFrame()
   {
        this.totalFrames++;
   }
   virtual void nextRefresh()
   {
        this.totalRefreshes++;
   }
   virtual short getRefreshRate()
   {
        int64 elapsed;
        elapsed = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        if (elapsed > 1LL) {
            short time;
            time = ((short) (this.totalRefreshes / (elapsed >> this.DEFAULT_SCALE_FACTOR)));
            return time;
        } else {
            return 0;
        }
   }
   virtual TimeDelayHelper getTimeDelayHelper()
   {
        return this.timeDelayHelper;
   }
   virtual uint16 * * to2DCharArray()
   {
        int64 totalTime;
        totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime >> this.DEFAULT_SCALE_FACTOR);
        if (totalTime > 0LL && this.updateDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            int framesPerSec;
            int refreshesPerSec;
            framesPerSec = ((int) (this.totalFrames / totalTime));
            if (framesPerSec < 10) {
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 1)][0] = this.SPACE_CHAR;
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 1)][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), framesPerSec)];
            } else if (framesPerSec < 100) {
                int tens;
                int removeTens;
                tens = framesPerSec / 10;
                removeTens = tens * 10;
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 1)][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), tens)];
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 1)][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), framesPerSec - removeTens)];
            } else {
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 1)][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 1)][1] = this.PLUS_CHAR;
            }
            refreshesPerSec = ((int) (this.totalRefreshes / totalTime));
            if (refreshesPerSec < 10) {
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 3)][0] = this.X_CHAR;
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 3)][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), refreshesPerSec)];
            } else if (refreshesPerSec < 100) {
                int tens;
                int removeTens;
                tens = refreshesPerSec / 10;
                removeTens = tens * 10;
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 3)][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), refreshesPerSec / 10)];
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 3)][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), refreshesPerSec - removeTens)];
            } else {
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 3)][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[JR_index((void *)(this.CHAR_ARRAY), 3)][1] = this.PLUS_CHAR;
            }
        }
        return this.CHAR_ARRAY;
   }
   virtual JString * toStringArray()
   {
        int64 totalTime;
        totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 10000LL);
        if (totalTime > 0LL) {
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 1)] = JR_ofLong(totalTime);
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 3)] = JR_ofLong(this.totalFrames);
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 5)] = JR_ofLong(this.totalFrames / totalTime);
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 7)] = JR_ofLong(this.totalRefreshes);
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 9)] = JR_ofLong(this.totalRefreshes / totalTime);
        } else {
            JString string;
            string = this.EMPTY_STRING;
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 1)] = string;
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 3)] = string;
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 5)] = string;
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 7)] = string;
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 9)] = string;
        }
        return this.STRING_ARRAY;
   }
   virtual JString toStringAt(int64 totalTime)
   {
      CommonSeps jtemp3;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 0)]);
        stringBuffer.appendlong(totalTime);
        stringBuffer.append(this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 2)]);
        stringBuffer.appendlong(this.totalFrames);
        stringBuffer.append(this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 4)]);
        stringBuffer.appendlong(this.totalFrames / totalTime);
        if (this.totalRefreshes > 0LL) {
            stringBuffer.append(this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 6)]);
            stringBuffer.appendlong(this.totalRefreshes);
            stringBuffer.append(this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), 8)]);
            stringBuffer.appendlong(this.totalRefreshes / totalTime);
            jtemp3 = CommonSeps_getInstance();
            stringBuffer.append(jtemp3.NEW_LINE);
        }
        return stringBuffer.toString();
   }
   virtual JString toString()
   {
        int64 totalTime;
        totalTime = this.timeDelayHelper.getElapsed(this.gameTickTimeDelayHelper.startTime);
        totalTime = (totalTime / 1000LL);
        if (totalTime > 0LL) {
            return this.toStringAt(totalTime);
        } else {
            return this.NOT;
        }
   }
};


void BaseGameStatistics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


