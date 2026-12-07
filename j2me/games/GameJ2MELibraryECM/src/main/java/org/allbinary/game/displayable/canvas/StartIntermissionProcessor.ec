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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Processor"
import "LogUtil"
import "CommonStrings"
import "AllBinaryGameCanvas"

public class StartIntermissionProcessor : Processor
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   AllBinaryGameCanvas gameCanvas;
   int64 WAIT;

   void jfields_StartIntermissionProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.WAIT = 5000LL;
   }
   StartIntermissionProcessor jinit_StartIntermissionProcessor_1(AllBinaryGameCanvas gameCanvas)
   {
      jinit_Processor_0();
      jfields_StartIntermissionProcessor();
      {
        this.gameCanvas = gameCanvas;
      }
      return this;
   }
   virtual void process()
   {
      TimeDelayHelper jtemp1;
      JObject jtemp2;
      JObject jtemp3;
        jtemp2 = this.gameCanvas.getStartIntermissionInterface();
        jtemp1 = ((TimeDelayHelper)((void * (*)(void *))JR_method(jtemp2, "getTimeDelayHelper"))(jtemp2));
        if (jtemp1.isElapsedTNT(this.WAIT)) {
            this.logUtil.putF(JR_lit("Intermission End"), this, this.commonStrings.PROCESS);
            jtemp3 = this.gameCanvas.getStartIntermissionInterface();
            ((void (*)(void *, bool))JR_method(jtemp3, "setEnabled"))(jtemp3, false);
        }
   }
};


void StartIntermissionProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


