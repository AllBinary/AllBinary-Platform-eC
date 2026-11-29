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
// package org.allbinary.game.layer.hud
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class LapInfo : JObject
{
public:
   int numberOfLaps;
   int totalLaps;
   LapInfo jinit_LapInfo_1(int totalLaps)
   {
      jinit_JObject_0();
      {
        this.totalLaps = totalLaps;
        this.numberOfLaps = 1;
      }
      return this;
   }
   virtual void add()
   {
        this.numberOfLaps++;
   }
   virtual int getCurrentLap()
   {
        return this.numberOfLaps;
   }
   virtual int getTotalLaps()
   {
        return this.totalLaps;
   }
   virtual bool isDone()
   {
        if (this.numberOfLaps >= this.totalLaps) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("isDone: "));
        stringBuffer.appendboolean(this.isDone());
        stringBuffer.append(JR_lit(" CurrentLap: "));
        stringBuffer.appendint(this.getCurrentLap());
        stringBuffer.append(JR_lit(" Total Laps: "));
        stringBuffer.appendint(this.getTotalLaps());
        return stringBuffer.toString();
   }
};

LapInfo LapInfo_NULL_LAP_INFO;

void LapInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LapInfo_NULL_LAP_INFO = (LapInfo { }).jinit_LapInfo_1(-1);
}


