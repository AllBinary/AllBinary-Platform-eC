/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
import "RTSPlayerGameInputProcessor"
import "RTSPlayerGameInput"
import "AllBinaryLayerManager"
import "GameKeyEvent"

public class RTSPlayerFireGameInputProcessor : RTSPlayerGameInputProcessor
{
public:
   RTSPlayerFireGameInputProcessor jinit_RTSPlayerFireGameInputProcessor_1(RTSPlayerGameInput rtsPlayerGameInput)
   {
      {
        jinit_RTSPlayerGameInputProcessor_1(rtsPlayerGameInput);
      }
      return this;
   }
   virtual void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
   {
        this.rtsPlayerGameInput.addForRemoval(gameKeyEvent);
   }
};


void RTSPlayerFireGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


