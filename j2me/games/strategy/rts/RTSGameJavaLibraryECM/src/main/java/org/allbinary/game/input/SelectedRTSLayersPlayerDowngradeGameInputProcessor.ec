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
import "SelectedRTSLayersPlayerGameInputProcessor"
import "SelectedRTSLayersPlayerGameInput"
import "AllBinaryLayerManager"
import "GameKeyEvent"

public class SelectedRTSLayersPlayerDowngradeGameInputProcessor : SelectedRTSLayersPlayerGameInputProcessor
{
public:
   SelectedRTSLayersPlayerDowngradeGameInputProcessor jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
   {
      {
        jinit_SelectedRTSLayersPlayerGameInputProcessor_1(selectedRTSLayersPlayerGameInput);
      }
      return this;
   }
   virtual void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
   {
        this.selectedRTSLayersPlayerGameInput.downgrade();
   }
};


void SelectedRTSLayersPlayerDowngradeGameInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


