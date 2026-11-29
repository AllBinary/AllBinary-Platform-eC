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
import "AllBinaryGameCanvas"

public class EndLevelIntermissionProcessor : Processor
{
public:
   AllBinaryGameCanvas gameCanvas;
   EndLevelIntermissionProcessor jinit_EndLevelIntermissionProcessor_1(AllBinaryGameCanvas gameCanvas)
   {
      jinit_Processor_0();
      {
        this.gameCanvas = gameCanvas;
      }
      return this;
   }
   virtual void process()
   {
        this.gameCanvas.processEndLevelIntermissionGameState();
   }
};


void EndLevelIntermissionProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


