/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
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
import "AllBinaryGameCanvas"
import "ProgressCanvasFactory"

public class InitGameProcessor : Processor
{
public:
   AllBinaryGameCanvas gameCanvas;
   InitGameProcessor jinit_InitGameProcessor_1(AllBinaryGameCanvas gameCanvas)
   {
      jinit_Processor_0();
      {
        this.gameCanvas = gameCanvas;
      }
      return this;
   }
   virtual void process()
   {
      ProgressCanvas jtemp1;
        jtemp1 = ProgressCanvasFactory_getInstance();
        if (jtemp1.isInGame()) {
            this.gameCanvas.setProcessGameProcessorInit();
        }
   }
};


void InitGameProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


