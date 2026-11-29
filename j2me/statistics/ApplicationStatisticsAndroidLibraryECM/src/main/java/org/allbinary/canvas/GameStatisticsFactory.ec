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
import "AndroidGameStatistics"
import "StringMaker"

//ActualPlatform
public class GameStatisticsFactory : AndroidGameStatistics
{
public:
   StringMaker stringBuffer;

   void jfields_GameStatisticsFactory()
   {
    this.stringBuffer = (StringMaker { }).jinit_StringMaker_0();
   }

   GameStatisticsFactory jinit_GameStatisticsFactory_0()
   {
      jinit_AndroidGameStatistics_0();
      jfields_GameStatisticsFactory();
      return this;
   }
   virtual void add(JString string)
   {
        if (this.stringBuffer.length() > 12000) {
            this.stringBuffer.delete_(0, this.stringBuffer.length());
            this.stringBuffer.append(JR_lit("Old Stats Cleared"));
        }
        this.stringBuffer.append(string);
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(AndroidGameStatistics::toString());
        jtemp1 = jtemp2.append(this.stringBuffer.toString());
        return jtemp1.toString();
   }
};

AndroidGameStatistics GameStatisticsFactory_SINGLETON;

void GameStatisticsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameStatisticsFactory_SINGLETON = (GameStatisticsFactory { }).jinit_GameStatisticsFactory_0();
}

AndroidGameStatistics GameStatisticsFactory_getInstance()
{
        return (GameStatisticsFactory_jclinit(), GameStatisticsFactory_SINGLETON);
}


