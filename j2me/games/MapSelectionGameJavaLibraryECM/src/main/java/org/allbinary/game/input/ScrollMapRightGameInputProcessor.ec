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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScrollMapGameInputProcessor"
import "ScrollMapPlayerGameInput"
import "AllBinaryLayerManager"
import "GameKeyEvent"

public class ScrollMapRightGameInputProcessor : ScrollMapGameInputProcessor
{
public:
   ScrollMapRightGameInputProcessor jinit_ScrollMapRightGameInputProcessor_1(ScrollMapPlayerGameInput scrollMapPlayerGameInput)
   {
      {
        jinit_ScrollMapGameInputProcessor_1(scrollMapPlayerGameInput);
      }
      return this;
   }
   virtual void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
   {
        this.scrollMapPlayerGameInput.right();
   }
};


void ScrollMapRightGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


